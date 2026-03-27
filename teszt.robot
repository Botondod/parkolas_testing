*** Settings ***
Library           Selenium2Library

#1. Bejelentkezes ellenorzese
#- Sikeres bejelentkezes ervenyes felhasznalonevvel es jelszoval
#- Sikertelen bejelentkezes hibas jelszo eseten
#- Sikertelen bejelentkezes nem letezo felhasznaloval
#- Kotelezo mezok ellenorzese ures bejelentkezesi adatoknal
#- Hibauzenet helyes megjelenitese sikertelen bejelentkezesnel
#- Kijelentkezes utan vedett oldalak eleresenek tiltasa

*** Test Cases ***
log in with valid credentials    
    Open Browser    https://parking-garage-app.netlify.app/    chrome
    Click Element     xpath=/html/body/div/main/div/div[1]/div/a[1]
    Sleep           1s
    Input Text      xpath=//*[@id="email"]    szabo.botond@diak.szbi-pg.hu
    Input Text      xpath=//*[@id="password"]    admin
    Click Button    xpath=//*[@id="login-button"]

log in with invalid password
    Open Browser    https://parking-garage-app.netlify.app/    chrome
    Click Element     xpath=/html/body/div/main/div/div[1]/div/a[1]
    Sleep           1s
    Input Text      xpath=//*[@id="email"]    szabo.botond@diak.szbi-pg.hu
    Input Text      xpath=//*[@id="password"]    wrongpassword
    Click Button    xpath=//*[@id="login-button"]
    Sleep           1s
    Page Should Contain Element    xpath=/html/body/div/main/div/div/div[1]

log in with non-existent user
    Open Browser    https://parking-garage-app.netlify.app/    chrome
    Click Element     xpath=/html/body/div/main/div/div[1]/div/a[1]
    Sleep           1s
    Input Text      xpath=//*[@id="email"]    non.existent@diak.szbi-pg.hu
    Input Text      xpath=//*[@id="password"]    admin
    Click Button    xpath=//*[@id="login-button"]
    Sleep           1s
    Page Should Contain Element    xpath=/html/body/div/main/div/div/div[1]


check mandatory fields
    Open Browser    https://parking-garage-app.netlify.app/    chrome
    Click Element     xpath=/html/body/div/main/div/div[1]/div/a[1]
    Sleep           1s
    Click Button    xpath=//*[@id="login-button"]
    Sleep           1s
    Page Should Contain Element    xpath=/html/body/div/main/div/div/div[1]


failed login error message
    Open Browser    https://parking-garage-app.netlify.app/    chrome
    Sleep           1s
    Click Element     xpath=/html/body/div/main/div/div[1]/div/a[1]
    Sleep           1s
    Input Text      xpath=//*[@id="email"]    szabo.botond@diak.szbi-pg.hu
    Input Text      xpath=//*[@id="password"]    wrongpassword
    Click Button    xpath=//*[@id="login-button"]
    Sleep           1s
    Page Should Contain Element    xpath=/html/body/div/main/div/div/div[1]


log out and access protected pages
    Open Browser    https://parking-garage-app.netlify.app/    chrome
    Click Element     xpath=/html/body/div/main/div/div[1]/div/a[1]
    Sleep           1s
    Input Text      xpath=//*[@id="email"]    szabo.botond@diak.szbi-pg.hu
    Input Text      xpath=//*[@id="password"]    admin
    Click Button    xpath=//*[@id="login-button"]
    Sleep           1s
    Page Should Contain Element    xpath=/html/body/div/main/div/div/div[1]
    Sleep           1s
    Click Element     xpath=/html/body/div/nav/div[2]/div/button
    Sleep           1s
    Page Should Contain Element    xpath=/html/body/div/main/div/div[1]