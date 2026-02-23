*** Settings ***
Library    SeleniumLibrary
Library    ../config/env_config.py
Resource   locators.robot

*** Keywords ***
Open MoRent Website
    ${url}=        Get Config Value    URL
    ${browser}=    Get Config Value    BROWSER
    ${headless}=   Get Config Value    HEADLESS    false
    Log    Browser launched with HEADLESS=${headless}

    Run Keyword If    '${headless}'=='true'    Open Headless Chrome    ${url}
    ...    ELSE    Open Visible Chrome    ${url}    ${browser}
    Maximize Browser Window
    Wait Until Page Contains Element    ${LOGIN_LINK}    10s

Open Visible Chrome
    [Arguments]    ${url}
    ${driver_path}=    Evaluate    __import__('webdriver_manager.chrome').ChromeDriverManager().install()
    Create WebDriver    Chrome    executable_path=${driver_path}
    Go To    ${url}
    Maximize Browser Window


Open Headless Chrome
    [Arguments]    ${url}
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${options}    add_argument    --headless
    Call Method    ${options}    add_argument    --disable-gpu
    ${driver_path}=    Evaluate    __import__('webdriver_manager.chrome').ChromeDriverManager().install()
    Create WebDriver    Chrome    executable_path=${driver_path}    options=${options}
    Go To    ${url}


Login With Valid Credentials
    ${email}=    Get Config Value    EMAIL
    ${password}=    Get Config Value    PASSWORD
    Click Element    ${LOGIN_LINK}
    Wait Until Page Contains Element    ${EMAIL_FIELD}    10s
    Input Text    ${EMAIL_FIELD}    ${email}
    Input Text    ${PASSWORD_FIELD}    ${password}
    Click Button    ${LOGIN_BUTTON}