*** Settings ***
Library        SeleniumLibrary


*** Variables ***

#${}    


*** Keywords ***
Sign Out Page Loaded
    Verify Sign Out Page Header Text
    Verify Sign Out Page Sub Header Text
    Sign Out Page Should Contain Sign In Button

Verify Sign Out Page Header Text
        Page Should Contain    Signed Out

Verify Sign Out Page Sub Header Text
        Page Should Contain    Thank you for using the CRM. See you next time!

Sign Out Page Should Contain Sign In Button
        Page Should Contain Link    Sign In
