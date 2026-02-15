*** Settings ***
Documentation                    The main Test Suite file
Resource    ../Resources/Common.resource
Resource    ../Resources/App.resource

Suite Setup   Common.Test Suite Start
Test Setup    Common.Start Test
Test Teardown    Common.End Test


*** Variables ***

${BROWSER}                chrome
${URL}                    https://automationplayground.com/crm/index.html
${LOGIN}                  admin@admin.com
${PASSWORD}               123


*** Test Cases ***
Home page should load
    [Documentation]        Docs
    [Tags]     1001    Home    Smoke
    User examines home page contents
    
Login should succeed with valid credentials
    [Documentation]        Docs
    [Tags]    1002     Login    Smoke
    App.Click Login link    normal
    App.Type valid login credentials    ${LOGIN}    ${PASSWORD}
    App.Click Submit button    valid


Login should fail with missing credentials
    [Documentation]        Docs
    [Tags]    1003    Login    Functional
    App.Click Login link    normal
    App.Leave login credentials empty
    App.Click Submit button    empty

Remember me checkbox should persist email address
    [Documentation]    Docs
    [Tags]    1003.1    Login    Functional
    App.Click Login link    normal
    App.Type valid login credentials    ${LOGIN}    ${PASSWORD}
    App.Click Remember me checkbox
    App.Click Submit button    valid
    App.Click Logout link
    App.Click Login link    remember me

Should be able to log out
    [Documentation]        Docs
    [Tags]    1004    Login    Functional
    App.Click Login link    normal
    App.Type valid login credentials     ${LOGIN}    ${PASSWORD}
    App.Click Submit button    valid
    App.Click Logout link

Customers page should display multiple customers
    [Documentation]        Docs
    [Tags]    1005    Contacts    Smoke
    App.Click Login link    valid
    App.Type valid login credentials    ${LOGIN}    ${PASSWORD}
    App.Click Submit button    valid
    App.Examine customers grid for multiple records

Should be able to add new customer
    [Documentation]    Docs
    [Tags]    1006    Contacts    Smoke
    App.Click Login link    valid
    App.Type valid login credentials    ${LOGIN}    ${PASSWORD}
    App.Click Submit button    valid
    App.Click New Customer button
    App.Type customer email
    App.Type customer first name
    App.Type customer last name
    App.Type customer city
    App.Select customer state
    App.Select gender
    App.Optionally check promotion checkbox
    App.Click "Submit" button

Should be able to cancel adding new customer
    [Documentation]    Docs
    [Tags]    1007    Contacts    Smoke
    App.Click Login link    valid
    App.Type valid login credentials    ${LOGIN}    ${PASSWORD}
    App.Click Submit button    valid
    App.Click New Customer button Then back to contact page
    

#Test Some Loops
#    [Documentation]        testing loops
#    [Tags]    Current
#    ${i}    Set Variable     ${1}
#    WHILE    $i == 1 OR $i == 2
#        log  Hello
#        ${i}    Set Variable     ${{$i + 1}}
#    END


        
