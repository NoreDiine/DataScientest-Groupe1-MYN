*** Settings ***
Library    SeleniumLibrary
Library    String

*** Keywords ***
Wait And Click
    [Arguments]    ${locator}    ${timeout}=10s
    Wait Until Page Contains Element    ${locator}    ${timeout}
    Wait Until Element Is Visible       ${locator}    ${timeout}
    Scroll Element Into View            ${locator}
    ${status}    ${msg}=    Run Keyword And Ignore Error    Click Element    ${locator}
    Run Keyword If    '${status}' == 'FAIL'    Click With JS Locator    ${locator}

Wait And Input
    [Arguments]    ${locator}    ${text}    ${timeout}=10s
    Wait Until Page Contains Element    ${locator}    ${timeout}
    Wait Until Element Is Visible       ${locator}    ${timeout}
    Scroll Element Into View            ${locator}
    Clear Element Text                  ${locator}
    Input Text                          ${locator}    ${text}

Click With JS Locator
    [Arguments]    ${locator}
    ${loc}=    Set Variable    ${locator}
    # Supporte locator xpath=... ou //...
    ${loc}=    Replace String    ${loc}    xpath=    ${EMPTY}
    Execute Javascript    var el=document.evaluate(arguments[0],document,null,XPathResult.FIRST_ORDERED_NODE_TYPE,null).singleNodeValue; if(el){el.click();}    ${loc}

Normalize Price
    [Arguments]    ${text}
  

    ${t}=    Set Variable    ${text}
    ${t}=    Replace String    ${t}    €    ${EMPTY}
    ${t}=    Replace String    ${t}    ${SPACE}    ${EMPTY}
    # espace insécable (souvent dans les prix)
    ${t}=    Replace String    ${t}    \u00A0    ${EMPTY}
    # supprime les séparateurs de milliers
    ${t}=    Replace String    ${t}    .    ${EMPTY}
    # virgule décimale -> point
    ${t}=    Replace String    ${t}    ,    .
    RETURN    ${t}

Try Close Cookie Banner
    ${ok}=    Run Keyword And Return Status    Page Should Contain Element    xpath=//button[contains(.,'Accepter') or contains(.,'Accept') or contains(.,'OK')]
    IF    ${ok}
        Wait And Click    xpath=//button[contains(.,'Accepter') or contains(.,'Accept') or contains(.,'OK')]    5s
    END
