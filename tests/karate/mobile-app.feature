Feature: TAIKI Mobile-App - Hauptbereiche

  Background:
    * configure driver = { type: 'chrome', executable: 'C:/Program Files/Google/Chrome/Application/chrome.exe', headless: true, addOptions: ['--no-sandbox', '--disable-dev-shm-usage', '--window-size=390,844'] }
    Given driver 'http://127.0.0.1:8000/dashboards/taiki-mobile-app-prototype.html'
    And waitFor('.nav')

  Scenario: 1 - Übersicht prüfen
    And match text('#overview-title') == 'Freigabeübersicht'
    And match text('#projectLabel') contains 'Muster-App 2026'
    And match text('#overview') contains 'CONDITIONAL_GO'
    And match text('#overview') contains '6'
    And match text('#overview') contains '8'

  Scenario: 2 - Lifecycle prüfen
    When driver.click('.nav button[data-view="lifecycle"]')
    And waitFor('#timeline .step')
    Then match text('#lifecycle-title') == 'Lifecycle'
    And match text('#timeline') contains 'Intake & Scope'
    And match text('#timeline') contains 'Gate Review'
    And match text('#timeline') contains 'Executive Summary'

  Scenario: 3 - Artefakte prüfen und suchen
    When driver.click('.nav button[data-view="artifacts"]')
    And waitFor('#artifactList .item')
    Then match text('#artifacts-title') == 'Artefakte'
    And match text('#artifactList') contains 'Testassessment'
    And match text('#artifactList') contains 'Security Review'
    When driver.input('#artifactSearch', 'Security')
    Then match text('#artifactList') contains 'Security Review'
    And match text('#artifactList') !contains 'Testassessment'

  Scenario: 4 - Evidence Pack prüfen
    When driver.click('.nav button[data-view="evidence"]')
    And waitFor('#evidenceList .card')
    Then match text('#evidence-title') == 'Evidence Pack'
    And match text('#evidenceList') contains 'Demo-Playwright-Suite'
    And match text('#evidenceList') contains '98 %'
    And match text('#evidenceList') contains '1,8 s'

  Scenario: 5 - Risiken und Gates prüfen
    When driver.click('.nav button[data-view="risks"]')
    And waitFor('#riskList .risk-row')
    Then match text('#risks-title') == 'Risiken & Gates'
    And match text('#riskList') contains 'Abhängigkeit bei Demo-Schnittstelle'
    And match text('#gateList') contains 'Sicherheit'
    And match text('#gateList') contains 'Freigabedokument'
    When driver.click('#demoSync')
    And waitFor('#statusRegion.success')
    Then match text('#statusTitle') == 'Demo-Sync abgeschlossen'
