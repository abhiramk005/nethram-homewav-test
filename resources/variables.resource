*** Variables ***
# ── URLs ────────────────────────────────────────────────────
${BASE_URL}             https://app.homewav.com/inmate/login/b7dc6947a455cd127e43c0e00262cfab?zone=2A&station=2A&gt=1
${HOME_URL}             https://app.homewav.com/inmate/
${SUCCESS_URL}          https://app.homewav.com/inmate/thread/1680275
${TUTORIALS_URL}        https://app.homewav.com/inmate/tutorials
${ADMIN_URL}            https://app.homewav.com/admin
${FAQ_URL}              https://app.homewav.com/inmate/faq
${BROWSER}              chrome
${TIMEOUT}              15s

# ── Test Credentials ────────────────────────────────────────
${VALID_INMATE_ID}      565656
${VALID_PIN}            1234
${INVALID_INMATE_ID}    111111
${INVALID_PIN}          5555
${ADMIN_USERNAME}       admin
${ADMIN_PASSWORD}       adminpassword