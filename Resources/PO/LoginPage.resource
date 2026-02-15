*** Settings ***
Library        SeleniumLibrary


*** Variables ***

#${}    


*** Keywords ***

Login Page Loads
    Wait Until Page Contains    Login
    Page Should Contain    Login
    Page Should Contain Button     id=submit-id
    Element Text Should Be    id=submit-id    Submit

Type A Valid Login
    [Arguments]    ${login}
    Input Text    id=email-id     ${login}

Type A Valid Password
    [Arguments]    ${password}
    Input Password    id=password    ${password}

Leave Fields empty
    Log    BACK LATER TO THIS

Click On Submit Button
    Click Button    id=submit-id

Select Remember Me Option
    Select Checkbox    id=remember

Login page loads with email pre-populated
    Run Keyword And Continue On Failure   Login Field Should be pre-populated
    Run Keyword And Continue On Failure    Password Field Should be pre-populated

Login Field Should be pre-populated
        Textfield Value Should Be    id=email-id    ${LOGIN}

Password Field Should be pre-populated
        Textfield Value Should Be    id=password   ${PASSWORD}