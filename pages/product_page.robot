*** Settings ***
Resource    ../resources/common_keywords.robot
Resource    ../resources/settings.robot
Library     SeleniumLibrary

*** Variables ***
${PRODUCT_CARD}            xpath=//li[contains(@class,'product')]
${FIRST_PRODUCT_LINK}      xpath=(//li[contains(@class,'product')]//a[contains(@class,'woocommerce-LoopProduct-link')] | //li[contains(@class,'product')]//a)[1]
${ADD_TO_CART_BTN_PRODUCT}    xpath=//button[contains(.,'Ajouter au panier') or contains(.,'Add to cart')]
${ADD_TO_CART_BTN_LISTING}  xpath=//a[contains(@class,'add_to_cart_button') or contains(@aria-label,'Add to cart')]



${ADD_TO_CART_BTN_PLUS}     xpath=//span[@class="ct-increase"]

${PRICE_REGULAR}            xpath=//del
${PRICE_SALE}               xpath=//ins

${ADD_SNAPBACK_TO_CART_LISTING}    xpath=//li[contains(@class,'product') and .//a[contains(normalize-space(.),'Snapback Cap')]]//a[contains(@class,'add_to_cart_button') or contains(@aria-label,'Add to cart')]


*** Keywords ***
Go To Shop
    ${base}=    Get Env Var    BASE_URL
    Go To    ${base}/boutique/
    Wait Until Page Contains Element    ${PRODUCT_CARD}    15s

Go To Accessories Category
    ${base}=    Get Env Var    BASE_URL
    Go To    ${base}/categorie-produit/accessories/
    Wait Until Page Contains Element    ${PRODUCT_CARD}    15s

Open First Product
    Wait And Click    ${FIRST_PRODUCT_LINK}

Open Any Product
    Open First Product
Add Product To Cart
    Wait And Click    ${ADD_TO_CART_BTN_PRODUCT}

Add Product To Cart From Product Page
    Wait Until Page Contains Element    ${ADD_TO_CART_BTN_PRODUCT}    15s
    Try Close Cookie Banner
    Wait And Click    ${ADD_TO_CART_BTN_PRODUCT}    15s

Add Product To Plus
    Wait And Click    ${ADD_TO_CART_BTN_PLUS}

Add Same Product N Times
    [Arguments]    ${n}
    FOR    ${i}    IN RANGE    ${n}
        Add Product To Plus
        Sleep    0.3s
    END

Should Show Regular Price Striked And Sale Price Or Skip
    ${has_promo}=    Run Keyword And Return Status    Page Should Contain Element    ${PRICE_REGULAR}
    IF    not ${has_promo}
        Skip    No promotion found on this product today (no <del>/<ins>).
    END
    Wait Until Page Contains Element    ${PRICE_SALE}    10s

Add Snapback Cap To Cart From Listing
    Go To Accessories Category
    Wait Until Page Contains Element    ${ADD_SNAPBACK_TO_CART_LISTING}    15s
    Try Close Cookie Banner
    Wait And Click    ${ADD_SNAPBACK_TO_CART_LISTING}    15s
    Sleep    1s
