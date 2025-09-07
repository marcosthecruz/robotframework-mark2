*** Settings ***
Library    Browser
Variables  ../../variables/env.py
Resource    ../../resources/web/web_keywords.resource
Resource    ../../resources/web/web_locators.resource

*** Variables ***
${HEADLESS}    False
# ${BASE_URL}    https://reqres.in

*** Keywords ***
Abrir Navegador E Ir Para A Home
    New Browser    chromium    headless=${HEADLESS}
    New Context
    New Page    ${BASE_URL}

Realizar Login Com Credenciais
    [Arguments]    ${email}            ${senha}
    Fill Text      ${INPUT_EMAIL}      ${email}
    Fill Text      ${INPUT_PASSWORD}   ${senha}
    Click          ${BTN_LOGIN}
    Wait For Elements State    ${LBL_USER}    visible
