# TAIKI Mobile-App - Bericht zu Funktionserweiterungen

## Aktueller Stand

Der Prototyp deckt fünf mobile Hauptbereiche ab:

1. Freigabeübersicht
2. Lifecycle
3. Artefakte
4. Evidence Pack
5. Risiken und Quality Gates

Vorhandene Funktionen sind die mobile Navigation, Lifecycle-Darstellung, Artefaktsuche und -filterung, Evidence-Anzeige, Risikodarstellung, Demo-Sync, lokaler JSON-Import und JSON-Export.

## Empfohlene Erweiterungen

| Priorität | Erweiterung | Nutzen | Sicherheits-/Umsetzungsgrenze |
|---|---|---|---|
| 1 | Validierter SharePoint-Import über eine autorisierte read-only-Schnittstelle | Verlässliche Aktualisierung mit freigegebenen Projektartefakten | Entra-/SPFx-Berechtigung, serverseitige Autorisierung und konfigurierte Bibliotheken |
| 1 | Persistente lokale Importhistorie | Vergleich mehrerer Testbestände und erneute Nutzung | Nur fiktive Daten; Kennzeichnung als Cache mit Löschfunktion |
| 1 | Import-Vorschau und Feldmapping | Fehler vor dem Datenwechsel sichtbar machen | Keine stillen Datenumwandlungen; Validierungsbericht anzeigen |
| 2 | Differenzansicht zwischen Importständen | Lifecycle-Fortschritt, Risks, Evidence und Gates verständlich vergleichen | Versions- und Zeitstempelinformationen erforderlich |
| 2 | Vollständige Quality-Gate-Berechnung | Frei-/Bedingt-/Nichtbewertbar-Entscheidungen transparent begründen | Regelmodell und Nachweisgrenzen versionieren |
| 2 | Export von Prüfberichten als PDF oder HTML | Managementfreigaben und Demo-Berichte | PDF erst nach erfolgreichem Datenschutzhinweis |
| 2 | Offline-Unterstützung | Nutzung in Präsentationen und Testumgebungen | Keine produktiven Daten; Cache-Versionierung und Widerruf |
| 3 | Rollen- und Freigabedialog | Reviewer, Testmanager und Projektleitung unterscheiden | SharePoint-/Entra-Identitäten und serverseitige Rollenprüfung |
| 3 | Barrierefreiheitsprüfung als automatischer Gate | Regelmäßige Tastatur-, Fokus- und Kontrastvalidierung | Automatisierte Prüfung ergänzt, ersetzt aber keine manuelle Prüfung |
| 3 | Audit-Protokoll für Import, Export und Statuswechsel | Nachvollziehbarkeit der Demo-Aktionen | Keine personenbezogenen oder sensiblen Daten protokollieren |

Der JSON-Import ist für eine verlässliche manuelle Aktualisierung geeignet: Die heruntergeladene SharePoint-Datei wird lokal geprüft, als externer fiktiver Testbestand gekennzeichnet und vollständig in den Prototyp übernommen. Das ersetzt jedoch keine automatische read-only-Synchronisierung. Für die erste Teststufe gelten daher ausdrücklich „herunterladen, lokal importieren und danach als Snapshot betrachten“. Änderungen in SharePoint werden erst nach einem erneuten Download und Import übernommen.

Für eine geführte Etappendemonstration sollten mehrere fiktive JSON-Dateien als Snapshot-Sammlung bereitgestellt werden. Jede Datei bildet einen späteren Zustand des Testmanagement-Lifecycles ab und wird Schritt für Schritt importiert:

1. **Stage 01 - Intake:** Anforderung, Scope und erste Lifecycle-Phase.
2. **Stage 02 - Planung:** Testkonzept, Testplan und initiale Artefakte.
3. **Stage 03 - Design:** Testbedingungen, Testfälle und Testdaten.
4. **Stage 04 - Ausführung:** Testergebnisse, Evidence und Defects.
5. **Stage 05 - Gate:** Risiken, Restrisiken und Quality-Gate-Entscheidung.
6. **Stage 06 - Abschluss:** Abnahme, Lessons Learned und Executive Summary.

Die Dateien können nach dem Muster `TEST-001_Stage-01_Intake.json` bis `TEST-001_Stage-06_Completion.json` benannt werden. Jede Stufe sollte nur den bis dahin gültigen Datenstand enthalten und für die vorherige Stufe rückwärtskompatibel bleiben. Eine optionale `stage`-Metainformation ermöglicht Fortschrittsanzeige, Datumsangabe und Nachweis der Importreihenfolge.

Empfohlene Metadaten pro Etappendatei:

- `stageId`
- `stageName`
- `sequence`
- `capturedAt`
- `previousStageId`
- `fictionalDataOnly`
- `project.code`
- `project.overallStatus`
- `project.gateStatus`

Die Benutzerführung sollte nach einem Import anzeigen, welche Etappe geladen wurde und welche nächste Stufe vorgesehen ist. Damit kann der Demonstrator den Lifecycle peu à peu vorführen, ohne Backend, Browser-OAuth oder eine automatische SharePoint-Anbindung zu benötigen. Ungültige oder aus der Reihenfolge geladene Stufen werden nicht still akzeptiert; stattdessen zeigt die Oberfläche einen Warnhinweis mit der erwarteten nächsten Etappe.

## Erzeugte Etappen-Snapshots

Die folgenden rein fiktiven JSON-Snapshots sind unter `dashboards/import-samples/` verfügbar:

| Etappe | Datei | Inhalt |
|---|---|---|
| 1 | `TEST-001_Stage-01_Intake.json` | Intake, Scope und initiales Risiko |
| 2 | `TEST-001_Stage-02_Planning.json` | Testkonzept, Testplan und Planungsgates |
| 3 | `TEST-001_Stage-03_Design.json` | Testbedingungen, Testfälle und Traceability-Evidence |
| 4 | `TEST-001_Stage-04_Execution.json` | Ausführungsergebnisse, Defects und erste Evidence |
| 5 | `TEST-001_Stage-05_Gate.json` | Retest, Restrisiken und Gate-Vorentscheidung |
| 6 | `TEST-001_Stage-06_Completion.json` | `CONDITIONAL_GO`, Abnahme und Abschlussartefakte |

Die Dateien werden nacheinander über **Risiken → JSON importieren** geladen. Der Import zeigt die aktuelle Etappe an und verhindert das Überspringen einer Stufe. Bereits geladene oder zurückliegende Etappen werden nicht still akzeptiert.

## API-/Datenmodell-Erweiterung

Die importierte Datei sollte um eine strukturelle Metadatenebene ergänzt werden:

- `schemaVersion`
- `source`
- `importedAt`
- `fictionalDataOnly`
- `dataOwner`
- `artifactVersion`
- `evidenceLinks`
- `gateRulesVersion`

Der bestehende Adapter kann dann zwischen Mobile-Daten, TEST-001- und TEST-002-Testbeständen unterscheiden, ohne datenabhängige UI-Logik in HTML zu duplizieren.

## Empfohlene nächste Umsetzung

1. Mobile-Qualität und Barrierefreiheit auf 320 px bis Tablet prüfen.
2. Import-Vorschau mit Schemafehlern und Datenstatistik ergänzen.
3. Read-only-SharePoint-Anbindung als eigenständige Evaluationsphase implementieren.
4. Quality-Gate-Berechnung aus versionierten Regeln statt statischer Anzeige.
5. Karate- und Responsive-Tests als wiederholbaren CI-Lauf einrichten.

## Ausführung der Karate-Browserprüfung

- Datum: 2026-12-10
- Runner: Karate 2.1.4
- Browser: Google Chrome im Headless-Modus
- Viewport: 390 x 844
- Ergebnis: 5 Featureszenarien erfolgreich, 0 fehlgeschlagen

| Bereich | Geprüfte Inhalte |
|---|---|
| Übersicht | Titel, Projektname, Gate-Entscheidung und Kennzahlen |
| Lifecycle | Navigation, Schritte und zentrale Lifecycle-Bezeichnungen |
| Artefakte | Listeninhalt sowie Suche mit Ergebnisfilter |
| Evidence Pack | Evidence-Quelle und Messwerte |
| Risiken und Gates | Risikoinhalt, Gates und Demo-Sync-Bestätigung |

Die ausführbaren Szenarien liegen in [tests/karate/mobile-app.feature](/D:/Users/A104037/GitHub/TAIKI/tests/karate/mobile-app.feature). Der generierte HTML-Bericht liegt nach der Ausführung unter `target/karate-reports/karate-summary.html`.
