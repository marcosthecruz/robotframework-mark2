*** Settings ***
Resource   ../../resources/mobile/mobile_keywords.resource

*** Variables ***
${APPIUM_URL}   http://127.0.0.1:4723
${APP_PATH}     /caminho/para/MeuApp.apk
${BTN_OK}       xpath=//android.widget.Button[@text="OK"]

*** Test Cases ***
Abrir App E Tocar Em OK
    [Tags]   mobile
    Conectar Ao App Android    ${APPIUM_URL}    ${APP_PATH}
    Tocar No Botao    ${BTN_OK}
