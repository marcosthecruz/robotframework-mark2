*** Settings ***
Library    AppiumLibrary

*** Keywords ***
Conectar Ao App Android
    [Arguments]    ${appium_url}    ${app_path}    ${udid}=    ${platformVersion}=
    Open Application    ${appium_url}
    ...  platformName=Android
    ...  automationName=UiAutomator2
    ...  app=${app_path}
    ...  newCommandTimeout=180
    # opcional: deviceName=${udid}  platformVersion=${platformVersion}

Tocar No Botao
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}    10s
    Click Element    ${locator}
