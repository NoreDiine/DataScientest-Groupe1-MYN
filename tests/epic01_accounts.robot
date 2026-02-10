*** Settings ***
Resource    ../resources/settings.robot
Resource    ../resources/testdata.robot
Resource    ../pages/login_page.robot

Suite Setup       Run Keywords    Load Environment Variables    AND    Open Browser To App
Suite Teardown    Close Browser

*** Test Cases ***
US1 - Email déjà utilisé refusé
    [Tags]    E01    US1    OBLIGATOIRE    CHROME
    Go To My Account
    ${email}=     Get Env Var    VALID_EMAIL
    ${password}=  Get Env Var    VALID_PASSWORD
    Register With Email And Password    ${email}    ${password}
    Should See Login Error

US2 - Connexion valide affiche message de bienvenue
    [Tags]    E01    US2    IMPORTANT    CHROME
    Go To My Account
    ${email}=     Get Env Var    VALID_EMAIL
    ${password}=  Get Env Var    VALID_PASSWORD
    Login With Valid Credentials    ${email}    ${password}
    Should Be Logged In
