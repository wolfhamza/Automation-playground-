*** Settings ***
Library        SeleniumLibrary


*** Variables ***

#${}    


*** Keywords ***

Contact Page Loaded
    Wait Until Page Contains    Our Happy Customers
    Page Should Contain    Our Happy Customers
    Page Should Contain Element    id=new-customer
    Element Text Should Be    id=new-customer    New Customer

Click On Sign Out
    Click Link    Sign Out

The contact page should contains a grid
    Page Should Contain Element    id=customers

The Contact Grid Should Contain More Than 1 Row
    ${count_contact}    Get Element Count    css:tbody>tr
    IF    $count_contact > 1
        log   Test OK
    ELSE
        Log    ${count_contact} row has been found
        Fail
    END

The Max Number Of Contact Should Be Six
    ${count_contact}    Get Element Count    css:tbody>tr
    IF    "${count_contact}" == "6"
        log   Test OK
    ELSE
        Log    ${count_contact} rows have been instead
        Fail
    END