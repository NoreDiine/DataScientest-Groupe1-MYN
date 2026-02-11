*** Settings ***
Resource    ../resources/common_keywords.robot

*** Variables ***
${MY_ACCOUNT_LINK}     xpath=//a[contains(.,'Mon compte') or contains(.,'Compte') or contains(@href,'compte') or contains(@href,'account') or contains(@href,'mon-compte') or contains(@href,'my-account')]
${LOGIN_EMAIL}         id=username
${LOGIN_PASSWORD}      id=password
${LOGIN_BUTTON}        xpath=//button[contains(.,'Connexion') or contains(.,'Se connecter') or @name='login']

${REGISTER_EMAIL}      id=reg_email
${REGISTER_PASSWORD}   id=reg_password
${REGISTER_BUTTON}     xpath=//button[contains(.,'S’inscrire') or contains(.,'Register') or @name='register']

${ERROR_BOX}           xpath=//*[contains(@class,'error') or contains(@class,'woocommerce-error')]

# ✅ preuve stable de connexion
${LOGOUT_LINK}         xpath=//a[contains(@href,'customer-logout') or contains(@href,'logout') or contains(.,'Log out') or contains(.,'Logout') or contains(.,'Déconnexion')]
${WELCOME_MESSAGE}     xpath=//*[contains(.,'Bonjour') and contains(.,'heureux de vous retrouver') and contains(.,'N’hésitez pas à regarder nos nouveautés, il y en a pour tous les gouts')]

*** Keywords ***
Go To My Account
    Wait And Click    ${MY_ACCOUNT_LINK}

Login With Valid Credentials
    [Arguments]    ${email}    ${password}
    Wait And Input    ${LOGIN_EMAIL}       ${email}
    Wait And Input    ${LOGIN_PASSWORD}    ${password}
    Wait And Click    ${LOGIN_BUTTON}

Register With Email And Password
    [Arguments]    ${email}    ${password}
    Wait And Input    ${REGISTER_EMAIL}     ${email}
    Wait And Input    ${REGISTER_PASSWORD}  ${password}
    Wait And Click    ${REGISTER_BUTTON}

Should See Login Error
    Wait Until Page Contains Element    ${ERROR_BOX}    10s

Should Be Logged In
    Wait Until Page Contains Element    ${WELCOME_MESSAGE}  15s
