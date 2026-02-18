*** Variables ***
# ── Locators ────────────────────────────────────────────────
# Identifier input (login page)
${LOC_ID_INPUT}         css:input.identifier_form_field
# Identifier input by name (used in Enter Identifier Using Dialer)
${LOC_ID_NAME}          name:identifier
# PIN input – name=pin matches both check-pin-form and set-pin-form
${LOC_PIN_INPUT}        css:input[name="pin"]
# PIN input scoped to check-pin-form only (post-ID-entry assertion)
${LOC_PIN_CHECK}        css:#check-pin-form input[name='pin']
# PIN input scoped to set-pin-form only (first-time PIN creation)
${LOC_SET_PIN_INPUT}    css:#set-pin-form input[name='pin']
# Dialpad Enter (✓) button  – id=buttonpound, aria-label="Enter"
${LOC_ENTER_BTN}        id:buttonpound
# Dialpad Back/clear button
${LOC_BACK_BTN}         id:buttonstar
# Feedback / error message container
${LOC_FEEDBACK}         css:div.feedback p
# Left sidebar navigation
${LOC_CONNECT_TAB}      xpath=//a[@aria-label='CONNECT']
${LOC_TUTORIALS_LINK}   xpath=//a[@aria-label='TUTORIALS']
# Right sidebar panels
${LOC_VISITORS_ONLINE}  id=online
${LOC_NOTIFICATION}     id=not
# Agreement form (shown on first login)
${LOC_AGREEMENT_FORM}   id=agreement-form
${LOC_AGREE_BTN}        css:input.agree
# Site-wide EULA accept button
${LOC_ACCEPT_TERMS}     id=accept_site_terms
# Post-login message button (active visitor action)
${LOC_MSG_BTN}          css:.message-visitor-button.active-visitor-actions.focusable.click-on-enter

