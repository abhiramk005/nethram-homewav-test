*** Settings ***
Documentation    Robot Framework test suite for HomeWAV Inmate App
...              Locators sourced from live HTML: app.homewav.com inmate login page
Library          SeleniumLibrary
Library          OperatingSystem
Library          String
Resource    ../resources/variables.resource
Resource    ../resources/locators.resource
Resource    ../resources/keywords.resource

Test Setup       Open Inmate Browser
Test Teardown    Close Browser
Suite Teardown   Close All Browsers



*** Test Cases ***

# ══════════════════════════════════════════════════════════
# SECTION: End-to-End Smoke
# ══════════════════════════════════════════════════════════

# Valid Inmate Login And Send Message
#     [Documentation]    Full E2E flow: log in via dialpad → click message button.
#     ...                Browser opens via Test Setup and closes automatically via Test Teardown.
#     [Tags]    Login    Messaging    E2E    Smoke
#     Enter Identifier Using Dialer    ${VALID_INMATE_ID}
#     Enter Pin Using Dialer           ${VALID_PIN}
#     Click Message Button


# ══════════════════════════════════════════════════════════
# SECTION: Login
# ══════════════════════════════════════════════════════════

C11436 - Check Login For Inmate
    [Documentation]    Valid inmate logs in with ID + PIN.
    ...                Priority: Critical | Type: Automated
    [Tags]    Login    Critical    Automated    C11436
    Inmate Login Page Is Displayed
    Connect Tab Is Active By Default
    Enter Identifier Using Dialer    ${VALID_INMATE_ID}
    PIN Input Is Visible
    Enter Pin Using Dialer           ${VALID_PIN}
    Inmate Is Logged In Successfully


C13883 - Check Login For Inmate Without PIN (Security Questions Enabled)
    [Documentation]    First-time login – inmate must create a PIN and answer two security questions.
    ...                Priority: Critical | Type: Automated
    [Tags]    Login    Critical    Automated    C13883
    Inmate Login Page Is Displayed
    Connect Tab Is Active By Default
    Enter Identifier Using Dialer    ${VALID_INMATE_ID}
    Feedback Contains                Your password has been reset
    Create New PIN                   ${VALID_PIN}
    Security Questions Section Is Visible
    Answer Security Question    1    What is your pet's name?    Fluffy
    Security Questions Section Is Visible
    Answer Security Question    2    What is your mother's maiden name?    Smith
    Inmate Is Logged In Successfully


C13884 - Check Login For Inmate Without PIN (Security Questions Disabled)
    [Documentation]    First-time login – inmate creates a PIN only (no security questions).
    ...                Priority: Critical | Type: Automated
    [Tags]    Login    Critical    Automated    C13884
    Inmate Login Page Is Displayed
    Connect Tab Is Active By Default
    Enter Identifier Using Dialer    ${VALID_INMATE_ID}
    Feedback Contains                Your password has been reset
    Create New PIN                   ${VALID_PIN}
    Inmate Is Logged In Successfully


C13902 - Check Non-Valid Inmate ID
    [Documentation]    Non-existent inmate ID shows "No current Visitors" error.
    [Tags]    Login    Critical    Automated    C13902

    Inmate Login Page Is Displayed
    Input Text    ${LOC_ID_INPUT}    ${INVALID_INMATE_ID}
    Click Element    ${LOC_ENTER_BTN}

    Wait Until Element Contains    ${LOC_FEEDBACK}     No current Visitors are registered for you – Try again later…    timeout=15s


C13899 - Check Non-Valid PIN
    [Documentation]    Wrong PIN shows "Invalid PIN" error message.
    ...                Priority: Critical | Type: Automated
    [Tags]    Login    Critical    Automated    C13899
    Inmate Login Page Is Displayed
    Connect Tab Is Active By Default
    Enter Identifier Using Dialer    ${VALID_INMATE_ID}
    PIN Input Is Visible
    Enter Pin Using Dialer           ${INVALID_PIN}
    Wait Until Element Contains    ${LOC_FEEDBACK}     Invalid PIN. Please check and try again…    timeout=15s


C11437 - Login As Inmate Via Admin
    [Documentation]    Admin navigates to Inmate Login via Facilities → Stations.
    ...                Preconditions: Admin is logged in. Facilities tab is visible.
    ...                Priority: High | Type: Accessibility
    [Tags]    Login    High    Accessibility    C11437
    Admin Is Logged In
    Admin Facility Tab Is Visible
    Admin Selects A Facility And Opens Stations
    Admin Clicks Inmate Login For The Station
    Inmate Login Page Is Displayed
    Enter Identifier Using Dialer    ${VALID_INMATE_ID}
    PIN Input Is Visible
    Enter Pin Using Dialer           ${VALID_PIN}
    Inmate Is Logged In Successfully


C11438 - Check Tutorials
    [Documentation]    Tutorials link on the login page navigates to the tutorials page.
    ...                Priority: (see CSV) | Type: Automated
    [Tags]    Login    Automated    C11438
    Inmate Login Page Is Displayed
    Click Element    ${LOC_TUTORIALS_LINK}
    Wait Until Location Is    ${TUTORIALS_URL}    timeout=${TIMEOUT}



C29045 - Check Inmate Agreement On The First Login
    [Documentation]    New inmate sees a facility agreement PDF and must acknowledge it.
    ...                Preconditions: Agreement PDF uploaded; inmate has never logged in.
    ...                Priority: Medium | Type: Other
    [Tags]    Login    Medium    C29045
    Inmate Agreement PDF Is Uploaded By Admin
    New Inmate Has Not Logged In Yet
    Inmate Login Page Is Displayed
    Enter Identifier Using Dialer    ${VALID_INMATE_ID}
    PIN Input Is Visible
    Enter Pin Using Dialer           ${VALID_PIN}
    Inmate Is Logged In Successfully
    Agreement Form Is Displayed
    Inmate Clicks I Agree


C14672 - Check Inmate Suspension
    [Documentation]    Suspended inmate sees "Inmate account is suspended" after entering ID.
    ...                Preconditions: Inmate has been suspended by facility admin.
    ...                Priority: Medium | Type: Other
    [Tags]    Login    Medium    C14672
    Inmate Is Suspended By Facility Admin
    Inmate Login Page Is Displayed
    Connect Tab Is Active By Default
    Enter Identifier Using Dialer    ${VALID_INMATE_ID}
    Feedback Contains    Inmate account is suspended


C14673 - Check Login After Suspension
    [Documentation]    Inmate can log in normally once suspension is lifted.
    ...                Preconditions: Inmate suspension removed by facility admin.
    ...                Priority: Medium | Type: Other
    [Tags]    Login    Medium    C14673
    Inmate Suspension Is Removed By Facility Admin
    Inmate Login Page Is Displayed
    Connect Tab Is Active By Default
    Enter Identifier Using Dialer    ${VALID_INMATE_ID}
    PIN Input Is Visible
    Enter Pin Using Dialer           ${VALID_PIN}
    Inmate Is Logged In Successfully


C14676 - Check Inmate Temporarily Suspension
    [Documentation]    Temporarily suspended inmate sees suspension message;
    ...                can log in once the suspension period expires.
    ...                Preconditions: Temporary suspension set by facility admin.
    ...                Priority: Medium | Type: Other
    [Tags]    Login    Medium    C14676
    Inmate Is Temporarily Suspended By Facility Admin
    Inmate Login Page Is Displayed
    Connect Tab Is Active By Default
    Enter Identifier Using Dialer    ${VALID_INMATE_ID}
    Feedback Contains    Inmate account is suspended
    Wait Until Suspension Time Expires
    Go To    ${BASE_URL}
    Enter Identifier Using Dialer    ${VALID_INMATE_ID}
    PIN Input Is Visible
    Enter Pin Using Dialer           ${VALID_PIN}
    Inmate Is Logged In Successfully


C23197 - Check Inmate Login Page Reloading
    [Documentation]    Page must not reload while the user is mid-flow entering their PIN.
    ...                Priority: Medium | Type: Other
    [Tags]    Login    Medium    C23197
    Inmate Login Page Is Displayed
    Connect Tab Is Active By Default
    Enter Identifier Using Dialer        ${VALID_INMATE_ID}
    PIN Input Is Visible
    Type Into PIN Field Without Submitting    ${VALID_PIN}
    Page Has Not Reloaded
    Click Element    ${LOC_ENTER_BTN}
    Inmate Is Logged In Successfully


C29185 - Check Login If Inmate Does Not Have Any Visitors
    [Documentation]    Login succeeds even when the inmate has no visitor connections.
    ...                Preconditions: Inmate account has zero visitor connections.
    ...                Priority: High | Type: Accessibility
    [Tags]    Login    High    Accessibility    C29185
    Inmate Has No Added Connections
    Inmate Login Page Is Displayed
    Enter Identifier Using Dialer    ${VALID_INMATE_ID}
    PIN Input Is Visible
    Enter Pin Using Dialer           ${VALID_PIN}
    Inmate Is Logged In Successfully
    Location Should Be    ${HOME_URL}


C34666 - Check Login if Zone Lock is Enabled (Wrong Zone Login)
    [Documentation]    Inmate assigned to a different zone is blocked when zone lock is enabled.
    ...                Preconditions: Facility has zone lock enabled (see C78367).
    ...                Priority: Medium | Type: Other
    [Tags]    Login    Medium    C34666
    Facility Has Zone Lock Enabled
    Go To    ${BASE_URL}
    Wait Until Element Is Visible    ${LOC_ID_INPUT}    timeout=${TIMEOUT}
    Enter Identifier Using Dialer    ${VALID_INMATE_ID}
    Feedback Contains    station is reserved


C34667 - Check Login if Zone Lock is Disabled
    [Documentation]    Any inmate can log in regardless of zone when zone lock is off.
    ...                Priority: Medium | Type: Other
    [Tags]    Login    Medium    C34667
    Admin Disables Zone Lock For Facility
    Inmate Login Page Is Displayed
    Enter Identifier Using Dialer    ${VALID_INMATE_ID}
    PIN Input Is Visible
    Enter Pin Using Dialer           ${VALID_PIN}
    Inmate Is Logged In Successfully


C62392 - Check Availability Status For Inmate Is Green When Logged In
    [Documentation]    After login the inmate's status dot appears in the visitors-online panel.
    ...                Priority: Medium | Type: Other
    [Tags]    Login    Medium    C62392
    Inmate Login Page Is Displayed
    Enter Identifier Using Dialer    ${VALID_INMATE_ID}
    PIN Input Is Visible
    Enter Pin Using Dialer           ${VALID_PIN}
    Inmate Is Logged In Successfully
    Element Should Be Visible    ${LOC_VISITORS_ONLINE}


C68120 - Check Login For Inmate With 3-Digit PIN
    [Documentation]    Inmate with a 3-digit PIN can log in successfully.
    ...                Priority: Medium | Type: Other
    [Tags]    Login    Medium    C68120
    Inmate Login Page Is Displayed
    Enter Identifier Using Dialer    ${VALID_INMATE_ID}
    PIN Input Is Visible
    Enter Pin Using Dialer           123
    Inmate Is Logged In Successfully


C75591 - Inmate Without Accounts Is Able To Login With Tablet
    [Documentation]    Inmate without an account logs in after PIN is set via the tablet API.
    ...                Preconditions: "Enable API for occupant credit operations" is ON (C75592).
    ...                Priority: High | Type: Other
    [Tags]    Login    High    C75591
    Tablet API For Occupant Credit Operations Is Enabled
    Admin Finds An Inmate In The Inmates Without Accounts Category
    Admin Sets PIN Via API Endpoint For Inmate    24002167    12345
    Inmate Login Page Is Displayed
    Enter Identifier Using Dialer    24002167
    PIN Input Is Visible
    Enter Pin Using Dialer           12345
    Inmate Is Logged In Successfully


# ══════════════════════════════════════════════════════════
# SECTION: Notifications
# ══════════════════════════════════════════════════════════

C13937 - Check Notifications Section
    [Documentation]    After login the "Inmates With Visitors Online" and "Notification" bars are visible.
    ...                Priority: (see CSV) | Type: Other
    [Tags]    Notifications    C13937
    Inmate Login Page Is Displayed
    Enter Identifier Using Dialer    ${VALID_INMATE_ID}
    PIN Input Is Visible
    Enter Pin Using Dialer           ${VALID_PIN}
    Inmate Is Logged In Successfully
    Element Should Be Visible    ${LOC_VISITORS_ONLINE}
    Element Should Contain       ${LOC_VISITORS_ONLINE}    Inmates With Visitors Online
    Element Should Be Visible    ${LOC_NOTIFICATION}
    Element Should Contain       ${LOC_NOTIFICATION}    Notification
