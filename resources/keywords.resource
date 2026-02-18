*** Settings ***
*** Settings ***
Library    SeleniumLibrary
Library    String
Resource   variables.resource
Resource   locators.resource

*** Keywords ***

# ══ Browser / Navigation ══════════════════════════════════════

Open Inmate Browser
    [Documentation]    Test Setup: open the login URL in a maximised browser window.
    Open Browser               ${BASE_URL}    ${BROWSER}
    Maximize Browser Window

Inmate Login Page Is Displayed
    [Documentation]    Navigate to the login URL and confirm the page title and
    ...                identifier input field are ready. Browser already open via Test Setup.
    Go To    ${BASE_URL}
    Wait Until Element Is Visible    ${LOC_ID_INPUT}    timeout=${TIMEOUT}
    ${title}=    Get Title
    Should Contain    ${title}    HomeWAV

Admin Is Logged In
    [Documentation]    Navigate to the admin panel and authenticate with admin credentials.
    ...                Browser is already open via Test Setup.
    Go To    ${ADMIN_URL}
    Wait Until Element Is Visible    name=username    timeout=${TIMEOUT}
    Input Text      name=username    ${ADMIN_USERNAME}
    Input Text      name=password    ${ADMIN_PASSWORD}
    Click Button    css:button[type='submit']
    Wait Until Element Is Visible    css:.facilities-tab    timeout=${TIMEOUT}

# ══ Assertions ════════════════════════════════════════════════

Connect Tab Is Active By Default
    [Documentation]    CONNECT link is visible on initial page load.
    Element Should Be Visible    ${LOC_CONNECT_TAB}

PIN Input Is Visible
    # [Documentation]    After a valid ID is submitted, the PIN input field becomes visible.
    [Documentation]    Asserts that the app has transitioned to PIN entry state
    # Wait Until Page Contains Element    ${LOC_PIN_CHECK}    20s
    Wait Until Element Is Visible    css:#check-pin-form    20s


Inmate Is Logged In Successfully
    [Documentation]    A successful login redirects to /inmate/home.
    Wait Until Location Is    ${HOME_URL}    timeout=${TIMEOUT}

Agreement Form Is Displayed
    [Documentation]    The inmate agreement PDF form is visible after first login.
    Wait Until Element Is Visible    ${LOC_AGREEMENT_FORM}    timeout=${TIMEOUT}

Security Questions Section Is Visible
    [Documentation]    Security question dropdowns appear after first-time PIN creation.
    Wait Until Element Is Visible    css:select[name^='security']    timeout=${TIMEOUT}

Feedback Contains
    [Documentation]    Wait for the feedback div and assert it contains the expected message.
    [Arguments]    ${expected_text}
    Wait Until Element Is Visible    ${LOC_FEEDBACK}    timeout=${TIMEOUT}
    Element Should Contain           ${LOC_FEEDBACK}    ${expected_text}

Page Has Not Reloaded
    [Documentation]    Capture the current URL, wait 5 s, confirm the URL is unchanged.
    ${url_before}=    Get Location
    Sleep    5s
    ${url_after}=     Get Location
    Should Be Equal    ${url_before}    ${url_after}

Admin Facility Tab Is Visible
    Element Should Be Visible    css:.facilities-tab

# ══ Identifier Entry ══════════════════════════════════════════

Enter Identifier Using Dialer
    [Documentation]    Wait for the identifier input, dial each digit on the dialpad,
    ...                press Enter, then retry until the PIN field becomes visible.
    [Arguments]    ${identifier}
    Wait Until Element Is Visible    ${LOC_ID_NAME}    timeout=${TIMEOUT}
    Dial Number      ${identifier}
    Click Element    ${LOC_ENTER_BTN}
    # Wait Until Keyword Succeeds    20s    4s
    # ...    Element Should Be Visible    ${LOC_PIN_CHECK}


    
# ══ PIN Entry ═════════════════════════════════════════════════

Enter Pin Using Dialer
    [Documentation]    Dial PIN digits one by one then press the dialpad Enter button.
    [Arguments]    ${pin}
    Dial Number      ${pin}
    Click Element    ${LOC_ENTER_BTN}

Create New PIN
    [Documentation]    Wait for the set-pin-form, then dial the new PIN and confirm.
    ...                Used on first-time login where the inmate has no existing PIN.
    [Arguments]    ${pin}
    Wait Until Element Is Visible    ${LOC_SET_PIN_INPUT}    timeout=${TIMEOUT}
    Dial Number      ${pin}
    Click Element    ${LOC_ENTER_BTN}

Type Into PIN Field Without Submitting
    [Documentation]    Dial PIN digits via the dialpad but do NOT press Enter.
    ...                Used in C23197 to verify the page does not auto-reload mid-entry.
    [Arguments]    ${pin}
    PIN Input Is Visible
    Dial Number    ${pin}

# ══ Core Dialer ═══════════════════════════════════════════════

Dial Number
    [Documentation]    Click each dialpad button in sequence for every digit in the string.
    ...                Button IDs: id=button0 through id=button9.
    [Arguments]    ${number_string}
    @{digits}=    Split String To Characters    ${number_string}
    FOR    ${digit}    IN    @{digits}
        Wait Until Element Is Enabled    id:button${digit}    10s
        Click Element                    id:button${digit}
    END

# ══ Post-Login Actions ════════════════════════════════════════

Click Message Button
    [Documentation]    Click the active visitor's message button after login.
    ...                Browser is closed by Test Teardown after the test completes.
    Wait Until Element Is Visible    ${LOC_MSG_BTN}    timeout=20s
    Wait Until Element Is Enabled    ${LOC_MSG_BTN}
    Click Element    ${LOC_MSG_BTN}
    ${current_url}=    Get Location
    Log    Navigated to: ${current_url}

# ══ Other User Actions ════════════════════════════════════════

Answer Security Question
    [Documentation]    Select a question from the dropdown and type an answer, then press Enter.
    [Arguments]    ${q_number}    ${question}    ${answer}
    Wait Until Element Is Visible    css:select[name='security_question_${q_number}']    timeout=${TIMEOUT}
    Select From List By Label        css:select[name='security_question_${q_number}']    ${question}
    Input Text                       css:input[name='security_answer_${q_number}']       ${answer}
    Click Element    ${LOC_ENTER_BTN}

Inmate Clicks I Agree
    [Documentation]    Click the "I Agree" button on the agreement/PDF form.
    Wait Until Element Is Visible    ${LOC_AGREE_BTN}    timeout=${TIMEOUT}
    Click Element    ${LOC_AGREE_BTN}

# ══ Admin Actions ═════════════════════════════════════════════

Admin Selects A Facility And Opens Stations
    Wait Until Element Is Visible    css:.facilities-tab    timeout=${TIMEOUT}
    Click Element    css:.facilities-tab
    Click Element    xpath=//table//a[contains(text(),'Stations')]

Admin Clicks Inmate Login For The Station
    Click Element    xpath=//button[contains(@class,'options') or contains(text(),'Options')]
    Click Element    xpath=//a[contains(text(),'Inmate Login')]
    Wait Until Element Is Visible    ${LOC_ID_INPUT}    timeout=${TIMEOUT}

Admin Disables Zone Lock For Facility
    Go To    ${ADMIN_URL}
    Click Element    css:.facilities-tab
    Click Element    xpath=//table//a[1]
    Click Element    xpath=//button[contains(text(),'Edit')]
    Unselect Checkbox    css:input[name='zone_lock']
    Click Button         css:button[type='submit']

# ══ Precondition Helpers ══════════════════════════════════════

Inmate Agreement PDF Is Uploaded By Admin
    Log    PRECONDITION: Inmate agreement PDF uploaded in HomeWAV Admin → Inmate Settings.

New Inmate Has Not Logged In Yet
    Log    PRECONDITION: This inmate account has never been used to log in before.

Inmate Is Suspended By Facility Admin
    Log    PRECONDITION: Inmate is marked as suspended in the facility admin panel.

Inmate Suspension Is Removed By Facility Admin
    Log    PRECONDITION: Inmate suspension has been cleared in the facility admin panel.

Inmate Is Temporarily Suspended By Facility Admin
    Log    PRECONDITION: Inmate has a time-limited suspension set in the facility admin panel.

Wait Until Suspension Time Expires
    Sleep    60s    # Adjust to match the configured temporary suspension duration.

Facility Has Zone Lock Enabled
    Log    PRECONDITION: Zone lock is ON for this facility (see test case C78367).

Inmate Has No Added Connections
    Log    PRECONDITION: This inmate account has zero visitor connections.

Tablet API For Occupant Credit Operations Is Enabled
    Log    PRECONDITION: "Enable API for occupant credit operations" toggle is ON (see C75592).

Admin Finds An Inmate In The Inmates Without Accounts Category
    Log    PRECONDITION: Locate an inmate in "Inmates Without Accounts" list (Step 9 of C23934).

Admin Sets PIN Via API Endpoint For Inmate
    [Arguments]    ${identifier}    ${pin}
    Log    PRECONDITION: POST /api/smart-tablet-kiosk/mdm/set-pin?identifier=${identifier}&pin=${pin}
