*** Settings ***
Resource    ../resources/common_keywords.robot

*** Variables ***
${ORDER_REVIEW}        xpath=//*[@id='order_review'] | //div[contains(@class,'woocommerce-checkout-review-order')]
${PICKUP_FEE_AMOUNT}   xpath=(//*[contains(.,'Point de vente')]/following::bdi[1])[1]

${MIN_ORDER_ERROR}     xpath=//*[contains(.,'minimum') and (contains(.,'10') or contains(.,'10,') or contains(.,'10.'))]

*** Keywords ***
Get Delivery Fee Text
    Wait Until Page Contains Element    ${ORDER_REVIEW}        15s
    Wait Until Page Contains Element    ${PICKUP_FEE_AMOUNT}   15s
    ${txt}=    Get Text    ${PICKUP_FEE_AMOUNT}
    RETURN    ${txt}

Should Block Order Under Minimum
    Wait Until Page Contains Element    ${MIN_ORDER_ERROR}    20s

Should Have Paid Delivery
    [Arguments]    ${expected_fee}
    ${txt}=    Get Delivery Fee Text
    ${norm}=   Normalize Price    ${txt}
    ${fee}=    Replace String    ${expected_fee}    ,    .
    Should Contain    ${norm}    ${fee}

Should Have Free Delivery
    ${txt}=    Get Delivery Fee Text
    ${norm}=   Normalize Price    ${txt}
    IF    '${norm}' == '0' or '${norm}' == '0.00'
        RETURN
    END
    Fail    Expected free delivery fee but got: ${txt}
