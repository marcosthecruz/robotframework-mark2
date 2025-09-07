*** Settings ***
Library    RequestsLibrary

*** Keywords ***
Criar Sessao API
    [Arguments]    ${base}
    Create Session    api    ${base}

GET Lista De Usuários Deve Retornar ${status}
    [Arguments]    ${status}=200
    ${resp}=    GET On Session    api    /users?page=2
    Should Be Equal As Integers    ${resp.status_code}    ${status}
    ${json}=    To Json    ${resp.content}
    Should Be True    ${json["page"]} == 2
