*** Settings ***
Library        SeleniumLibrary


*** Variables ***

${LANDING_PAGE_HEADER_TEXT}        Customers Are Priority One!
${LANDING_PAGE_SIGN_IN_LOCATOR}    id=SignIn
${LANDING_PAGE_SIGN_IN_LOCATOR_TEXT}    Sign In
#${}    

*** Keywords ***


Elements should exist per requirements
    Verify The Header Text
    Verify The Sign In button

Verify The Header Text
    Wait Until Page Contains    ${LANDING_PAGE_HEADER_TEXT}
    Page Should Contain    ${LANDING_PAGE_HEADER_TEXT}

Verify The Sign In button
    Page Should Contain Element    ${LANDING_PAGE_SIGN_IN_LOCATOR}
    Element Text Should Be     ${LANDING_PAGE_SIGN_IN_LOCATOR}    ${LANDING_PAGE_SIGN_IN_LOCATOR_TEXT}

Click On Sign In Link Button
    Click Link    Sign In
