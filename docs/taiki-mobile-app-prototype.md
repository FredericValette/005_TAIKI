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
- Responsive Darstellung ab 320 px ohne horizontales Tabellen-Scrolling
- Tastaturfokussierung, Live-Statusmeldung und statusbegleitende Textbezeichnungen

## Daten und Statuswerte

Der Prototyp orientiert sich am vorhandenen TAIKI-Datenmodell:

- Gate-Entscheidungen: `GO`, `CONDITIONAL_GO`, `NO_GO`, `NOT_ASSESSABLE`
- Risikostatus: `open`, `mitigating`, `accepted`, `closed`
- Evidence-Arten: `document`, `metric`, `test_result`, `interview`, `system_observation`

Alle Beispiele tragen einen Demonstrationshinweis und enthalten weder reale Personen-, Kunden- noch Projektdaten.

## SharePoint-Musterkonfiguration

`dashboards/config/taiki-mobile.example.json` enthält ausschließlich Platzhalter für eine spätere Konfiguration. Die Datei setzt keine Zugriffe um. Alle Lese-, Schreib- und Sync-Funktionen sind ausdrücklich deaktiviert.

Produktivzugriffe dürfen erst mit einer separaten, autorisierten Backend- oder Integrationsebene umgesetzt werden. SharePoint-Berechtigungen müssen unabhängig von der Oberfläche serverseitig beziehungsweise durch SharePoint selbst erzwungen werden. Keine realen Tenant-URLs, Zugangsdaten oder Tokens in diesem Repository speichern.

## Nicht Bestandteil

- Produktive SharePoint-Anbindung oder Authentifizierung
- Backend oder Datenbank
- Prince-/PDF-Ausgabe
- Persistente Browser-Speicherung
- PWA oder Offline-Synchronisierung
- Ausführung realer PMO-Agenten
