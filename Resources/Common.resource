*** Settings ***
Library                            SeleniumLibrary


*** Keywords ***

Start Test
    Open web browser
    Navigate to home page address


End Test
    Close All Browsers


Test Suite Start
    #Set Selenium Speed    0.4
    Set Selenium Timeout    10


Open web browser
    Open Browser    about:blank    ${BROWSER}
    Maximize Browser Window

Navigate to home page address
    Go To    ${URL} 

