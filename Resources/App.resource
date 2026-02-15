*** Settings ***
Resource        PO/LandingPage.resource
Resource        PO/LoginPage.resource
Resource        PO/ContactPage.resource
Resource        PO/SignOutPage.resource
Resource        Common.resource

*** Keywords ***
User examines home page contents
    LandingPage.Elements should exist per requirements


Click Login link
    [Arguments]    ${scenario}
    LandingPage.Click On Sign In Link Button
    LoginPage.Login Page Loads
    IF    $scenario == 'remember me'
        LoginPage.Login page loads with email pre-populated
    END
    


Type valid login credentials
    [Arguments]       ${login}        ${password}
    LoginPage.Type A Valid Login    ${login}
    LoginPage.Type A Valid Password     ${password}

Leave login credentials empty
    LoginPage.Leave Fields empty

Click Submit button
    [Arguments]      ${scenario}
    LoginPage.Click On Submit Button
    IF    $scenario == 'valid'
        ContactPage.Contact Page Loaded
    ELSE IF    $scenario == 'empty'
       LoginPage.Login Page Loads
    ELSE
        Log    Wrong Argument
        Skip
    END
    

Click Remember me checkbox
    LoginPage.Select Remember Me Option

Click Logout link
    ContactPage.Click On Sign Out
    SignOutPage.Sign Out Page Loaded
    
Examine customers grid for multiple records
    ContactPage.The contact page should contains a grid
    ContactPage.The Contact Grid Should Contain More Than 1 Row
    ContactPage.The Max Number Of Contact Should Be Six

Click New Customer button
        Click Link    id=new-customer
        Page Should Contain    Add Customer

Type customer email
    Input Text    id=EmailAddress    Miloud@yahoo.fr
Type customer first name
    Input Text    id=FirstName    Miloud
Type customer last name
    Input Text    id=LastName    Bennani
Type customer city
    Input Text    id=City   Washinton DC
Select customer state
    Click Element    id=StateOrRegion
    Select From List By Value    id=StateOrRegion    WA
Select gender
    Select Radio Button    gender     male
Optionally check promotion checkbox
    Select Checkbox     xpath://input[@type='checkbox']
Click "Submit" button
    Click Button    Submit
    Page Should Contain Element    id=Success
    Page Should Contain    Success! New customer added.


Click New Customer button Then back to contact page
        Click New Customer button
        Click Link    Cancel
        ContactPage.Contact Page Loaded
    


