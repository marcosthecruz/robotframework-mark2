*** Settings ***
Resource    ../../resources/api/api_keywords.resource
Variables   ../../variables/env.py
Suite Setup    Criar Sessao API    ${BASE_URL}

*** Test Cases ***
Listar Usuários Deve Funcionar
    [Tags]    api
    GET Lista De Usuários Deve Retornar  200
