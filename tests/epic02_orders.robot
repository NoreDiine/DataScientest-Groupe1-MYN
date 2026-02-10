*** Settings ***
Resource    ../resources/settings.robot
Resource    ../pages/product_page.robot
Resource    ../pages/cart_page.robot
Resource    ../pages/checkout_page.robot
Resource    ../resources/common_keywords.robot

Suite Setup       Run Keywords    Load Environment Variables    AND    Open Browser To App
Suite Teardown    Close Browser
*** Variables ***

${MAX_AUTORISE}    5
${XPATH_QUANTITE}    css:input[aria-label='Product quantity']
*** Test Cases ***
US8 - Produit en promo affiche ancien prix barré sur page produit
    [Tags]    E02    US8    OBLIGATOIRE    CHROME
    Go To Shop
    Open First Product
    Should Show Regular Price Striked And Sale Price Or Skip

US6 - Quantité > 5 bloquée
    Go To Shop
    Open First Product
    Add Same Product N Times    6
    ${valeur_actuelle}=    Get Element Attribute    ${XPATH_QUANTITE}    value
    ${quantite_num}=    Convert To Integer    ${valeur_actuelle}
    Should Be True    ${quantite_num} <= ${MAX_AUTORISE}    La quantité (${quantite_num}) dépasse le maximum autorisé (${MAX_AUTORISE}) !

TC-US5-02 - Livraison gratuite si commande >= 50€
    [Tags]    E02    US5    OBLIGATOIRE    CHROME
    ${threshold}=    Get Env Var    FREE_SHIPPING_THRESHOLD

    Go To Shop
    Open Any Product
    FOR    ${i}    IN RANGE    0    10
        Add Product To Cart
    END
    Go To Cart
    ${total}=    Get Cart Total Amount
    IF    ${total} < float(${threshold})
        Skip    Unable to reach ${threshold}€ with current product after multiple adds. Total=${total}.
    END
    Go To Checkout
    Should Have Free Delivery