# TAIKI Mobile-App-Prototyp

## Zweck

Dieser eigenständige HTML-Prototyp zeigt auf Smartphone-Breiten die TAIKI-Bereiche Übersicht, Lifecycle, Artefakte, Evidence Pack sowie Risiken und Quality Gates. Sämtliche angezeigten Daten sind fiktiv und dienen ausschließlich der Demonstration.

## Lokal öffnen

Die Datei kann direkt im Browser geöffnet werden:

```text
dashboards/taiki-mobile-app-prototype.html
```

Alternativ kann das Repository lokal mit einem einfachen statischen Server bereitgestellt werden:

```bash
python3 -m http.server 8000
```

Danach: `http://localhost:8000/dashboards/taiki-mobile-app-prototype.html`

## Enthaltene Funktionen

- Mobile-Navigation mit fünf Hauptansichten
- Geführter Lifecycle
- Artefaktsuche und Statusfilter mit Detailansicht
- Evidence-Darstellung mit Quelle, Messwert, Schwelle, Ergebnis und Einschränkungen
- Risiken, Abweichungen und Gate Readiness
- Markierte Demo-Aktionen: Sync-Simulation und JSON-Export
- Lade-, Leer-, Fehler- und Bestätigungszustände für Import und Demo-Aktionen
- Responsive Darstellung ab 320 px ohne horizontales Tabellen-Scrolling
- Tastaturfokussierung, Live-Statusmeldung und statusbegleitende Textbezeichnungen

## Demo-Beschreibung für den Pull Request

Der Prototyp zeigt die mobile TAIKI-Oberfläche auf fünf Ansichten: Übersicht, Lifecycle, Artefakte, Evidence Pack sowie Risiken und Quality Gates. Die Navigation ist für Touch-Bedienung ausgelegt und bleibt auf Smartphone-Breiten ohne horizontales Tabellen-Scrolling nutzbar.

Die Testdatei `TEST-001_Testmanagement_Lifecycle_v3.json` kann unter **Risiken → JSON importieren** manuell lokal ausgewählt werden. Nach der Validierung kennzeichnet die Oberfläche den Datenbestand als externen fiktiven Testbestand. Ungültige, zu große oder nicht unterstützte JSON-Dateien werden mit einer verständlichen Fehlermeldung abgefangen.

Lade-, Leer-, Erfolgs- und Fehlzustände sind als statusbegleitende Bereiche mit Text und klaren visuellen Hinweisen umgesetzt. Es erfolgen weder SharePoint-, Entra- noch OAuth-Zugriffe.

## Daten und Statuswerte

Der Prototyp orientiert sich am vorhandenen TAIKI-Datenmodell:

- Gate-Entscheidungen: `GO`, `CONDITIONAL_GO`, `NO_GO`, `NOT_ASSESSABLE`
- Risikostatus: `open`, `mitigating`, `accepted`, `closed`
- Evidence-Arten: `document`, `metric`, `test_result`, `interview`, `system_observation`

Alle Beispiele tragen einen Demonstrationshinweis und enthalten weder reale Personen-, Kunden- noch Projektdaten.

## SharePoint-Musterkonfiguration

`dashboards/config/taiki-mobile.example.json` enthält ausschließlich Platzhalter für eine spätere Konfiguration. Die Datei setzt keine Zugriffe um. Alle Lese-, Schreib- und Sync-Funktionen sind ausdrücklich deaktiviert.

Produktivzugriffe dürfen erst mit einer separaten, autorisierten Backend- oder Integrationsebene umgesetzt werden. SharePoint-Berechtigungen müssen unabhängig von der Oberfläche serverseitig beziehungsweise durch SharePoint selbst erzwungen werden. Keine realen Tenant-URLs, Zugangsdaten oder Tokens in diesem Repository speichern.

## Manueller Import aus SharePoint

Für die erste Teststufe wird kein SharePoint-Zugriff aus dem Browser hergestellt:

1. Öffnen Sie in SharePoint den Testordner `Shared Documents/My`.
2. Öffnen Sie die Testdatei `TEST-001_Testmanagement_Lifecycle_v3.json`.
3. Laden Sie die JSON-Datei über die SharePoint-Downloadfunktion lokal herunter.
4. Öffnen Sie `dashboards/taiki-mobile-app-prototype.html` direkt im Browser oder über einen lokalen statischen Server.
5. Wechseln Sie zu **Risiken** und wählen Sie **JSON importieren**.
6. Wählen Sie die heruntergeladene JSON-Datei aus. Ungültige oder nicht unterstützte Dateien werden mit einer verständlichen Fehlermeldung abgewiesen.

Importierte Daten werden als **Externer fiktiver Testbestand** gekennzeichnet. Der Import ist auf maximal 5 MB begrenzt und verwendet ausschließlich eine lokale Browser-Datei. Es werden keine Daten an SharePoint, Entra oder einen externen Dienst gesendet.

Unterstützt werden mobile TAIKI-Daten sowie die Testbestände `TEST-001` und `TEST-002`. Die Testdatei `TEST-001_Testmanagement_Lifecycle_v3.json` enthält keine produktiven SharePoint-Links, Zugangsdaten oder reale Personen- beziehungsweise Kundendaten.

Für eine Etappendemo stehen sechs rein fiktive Snapshot-Dateien in `dashboards/import-samples/` bereit. Laden Sie sie der Reihe nach in den Prototyp:

1. `TEST-001_Stage-01_Intake.json`
2. `TEST-001_Stage-02_Planning.json`
3. `TEST-001_Stage-03_Design.json`
4. `TEST-001_Stage-04_Execution.json`
5. `TEST-001_Stage-05_Gate.json`
6. `TEST-001_Stage-06_Completion.json`

Der Prototyp kennzeichnet die geladene Etappe und lässt keine Übersprung der numerischen Reihenfolge zu.

Als spätere Evaluationsstufe kann eine read-only-Anbindung über SharePoint REST/SPFx geprüft werden. Diese Stufe erfordert eine separate autorisierte Integration, Entra-App- oder SharePoint-API-Berechtigungen und serverseitige beziehungsweise SharePoint-eigene Zugriffskontrolle. Sie ist in diesem Prototyp nicht implementiert.

## Nicht Bestandteil

- Produktive SharePoint-Anbindung oder Authentifizierung
- Backend oder Datenbank
- Prince-/PDF-Ausgabe
- Persistente Browser-Speicherung
- PWA oder Offline-Synchronisierung
- Ausführung realer PMO-Agenten
