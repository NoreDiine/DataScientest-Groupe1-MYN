*** Settings ***
Library    SeleniumLibrary
Library    dotenv
Library    OperatingSystem
Library    String

*** Variables ***
${IMPLICIT_WAIT}    0s
${TIMEOUT}          10s

*** Keywords ***
Load Environment Variables
    Load Dotenv

Get Env Var
    [Arguments]    ${var_name}
    ${value}=    Get Environment Variable    ${var_name}
    ${value}=    Strip String    ${value}
    Run Keyword If    '${value}' == ''    Fail    Variable ${var_name} is missing or empty in .env
    RETURN    ${value}

Open Browser To App
    ${BASE_URL}=    Get Env Var    BASE_URL
    ${BROWSER}=     Get Env Var    BROWSER

    Log To Console    BASE_URL=${BASE_URL}
    Log To Console    BROWSER=${BROWSER}

    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout        ${TIMEOUT}
    Set Selenium Implicit Wait  ${IMPLICIT_WAIT}

Close Browser
    Close All Browsers
