*** Settings ***
Resource    ../resources/common_keywords.robot
Resource    ../resources/settings.robot
Library     SeleniumLibrary

*** Variables ***
${CART_LINK}        xpath=//a[contains(@href,'panier') or contains(@href,'cart')]

${CART_ITEM_1_XP}   (//tr[contains(@class,'cart_item')])[1]
${QTY_INPUT}        xpath=${CART_ITEM_1_XP}//input[contains(@class,'qty') or @type='number']
${QTY_INCREASE}     xpath=${CART_ITEM_1_XP}//*[contains(@class,'ct-increase')]

${UPDATE_CART_BTN}  xpath=//button[contains(.,'Mettre à jour') or contains(.,'Update')]

${CHECKOUT_BUTTON}  xpath=//a[contains(@class,'checkout-button')]

${PROMO_INPUT}      id=coupon_code
${PROMO_APPLY_BTN}  xpath=//button[contains(.,'Appliquer') or contains(.,'Apply')]
${PROMO_ERROR}      xpath=//*[contains(@class,'error') or contains(@class,'woocommerce-error')]
${DISCOUNT_LINE}    xpath=//*[contains(@class,'cart-discount') or contains(@class,'coupon-') or contains(.,'Coupon') or contains(.,'PROMO')]

${REGULAR_PRICE_CART}   xpath=//del
${SALE_PRICE_CART}      xpath=//ins

${CART_SUBTOTAL}    xpath=//*[contains(@class,'cart-subtotal')]//bdi | //tr[contains(@class,'cart-subtotal')]//bdi
${CART_TOTAL}       xpath=//*[contains(@class,'order-total')]//bdi | //tr[contains(@class,'order-total')]//bdi

*** Keywords ***
Go To Cart
    Wait And Click    ${CART_LINK}

Go To Cart Page
    ${base}=    Get Env Var    BASE_URL
    Go To    ${base}/panier/
    Wait Until Page Contains Element    ${CHECKOUT_BUTTON}    15s

Go To Cart And Ensure Checkout Visible
    Go To Cart Page

Go To Checkout
    Wait And Click    ${CHECKOUT_BUTTON}    15s

Apply Promo Code
    [Arguments]    ${code}
    Wait And Input    ${PROMO_INPUT}    ${code}
    Wait And Click    ${PROMO_APPLY_BTN}

Should See Promo Applied
    Wait Until Page Contains Element    ${DISCOUNT_LINE}    15s

Should See Promo Error
    Wait Until Page Contains Element    ${PROMO_ERROR}    10s

Should Show Regular Price Striked And Sale Price In Cart Or Skip
    ${has_promo}=    Run Keyword And Return Status    Page Should Contain Element    ${REGULAR_PRICE_CART}
    IF    not ${has_promo}
        Skip    No promotion display in cart for this product today.
    END
    Wait Until Page Contains Element    ${SALE_PRICE_CART}    10s

Get Cart Total Amount
    ${has_total}=    Run Keyword And Return Status    Page Should Contain Element    ${CART_TOTAL}
    IF    ${has_total}
        ${txt}=    Get Text    ${CART_TOTAL}
    ELSE
        Wait Until Page Contains Element    ${CART_SUBTOTAL}    10s
        ${txt}=    Get Text    ${CART_SUBTOTAL}
    END
    ${norm}=    Normalize Price    ${txt}
    ${amount}=    Evaluate    float(${norm})
    RETURN    ${amount}
