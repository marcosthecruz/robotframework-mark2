*** Settings ***
Resource    ../../resources/web/web_keywords.resource
Resource    ../../resources/web/web_locators.resource
Variables   ../../variables/env.py
Test Setup  Abrir Navegador E Ir Para A Home

*** Test Cases ***
Login Válido
    Realizar Login Com Credenciais    standard_user    secret_sauce
    
Login Válido Deveria Exibir Nome Do Usuário
    [Tags]    web    smoke
    Realizar Login Com Credenciais    standard_user    secret_sauce
