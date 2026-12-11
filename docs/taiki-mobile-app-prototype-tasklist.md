# TAIKI Mobile-App-Prototyp – Aufgabenliste

**Status:** Umsetzung
**Branch:** `prototype/mobile-app-html`
**Ausgangspunkt:** eigenständige, mobiloptimierte HTML-Datei; zunächst ohne Prince/PDF, Backend oder produktive SharePoint-Anbindung.

## Ziel

Einen leicht lokal ausführbaren Mobile-First-Prototyp für TAIKI erstellen. Die Bedienung soll den Lifecycle, Artefakte, Evidence Packs, Risiken und Quality Gates auf einem Smartphone verständlich machen. Es werden ausschließlich fiktive Beispieldaten verwendet.

## Aufgaben

### 1. Umfang und Datenmodell festlegen
- [x] Mobile-Hauptansichten festlegen: Übersicht, Lifecycle, Artefakte, Evidence Pack, Risiken/Abweichungen und Quality Gates.
- [x] Navigation und Nutzerabläufe für Smartphone definieren.
- [x] Datenobjekte und Statuswerte aus der vorhandenen TAIKI-SPA prüfen und für den Prototyp reduzieren.
- [x] Fiktive Beispieldaten erstellen; keine echten Personen-, Kunden- oder Projektdaten übernehmen.

### 2. Eigenständige HTML-Datei erstellen
- [x] `dashboards/taiki-mobile-app-prototype.html` als einzelne HTML-Datei anlegen.
- [x] Semantisches HTML und eingebettetes CSS/JavaScript verwenden; keine zusätzliche Build-Pipeline voraussetzen.
- [x] Gestaltung an TAIKI anlehnen und eine klare, für Touch geeignete Mobile-Oberfläche entwickeln.
- [x] Lifecycle als geführte, schrittweise Ansicht darstellen.
- [x] Artefaktliste mit Suche/Filter und kompakter Detailansicht ergänzen.
- [x] Evidence Pack mit Quelle, Messwert, Schwellenwert, Ergebnis und nachvollziehbaren Hinweisen darstellen.
- [x] Risiken, Abweichungen und Gate-Readiness gut erkennbar darstellen.
- [x] Lade-, Leer-, Fehler- und Bestätigungszustände ergänzen.

### 3. Prototyp-Interaktionen umsetzen
- [x] Navigation zwischen den Hauptansichten ermöglichen.
- [x] Lifecycle-Schritte und Artefaktdetails aufrufbar machen.
- [x] Beispielhafte Filterung und Suche ergänzen.
- [x] Nicht-produktive Aktionen wie Statuswechsel oder Sync-Simulation klar als Demo kennzeichnen.
- [x] Optional JSON-Export für die fiktiven Prototypdaten ergänzen.
- [x] Falls Browser-Speicher genutzt wird, darauf hinweisen und nur Beispieldaten speichern.
- [x] Manuellen JSON-Import aus einer lokalen oder aus SharePoint heruntergeladenen Datei ergänzen.
- [x] JSON-Struktur und erforderliche Datenfelder für den Import validieren.
- [x] Fehlermeldung für ungültige oder nicht zuordbare JSON-Dateien anzeigen.
- [x] Importierte Daten klar als externen Testbestand kennzeichnen.
- [x] Optional JSON-Export des importierten Testbestands ergänzen.
- [x] Sechs fortlaufende JSON-Snapshots für die Lifecycle-Etappen bereitstellen.

### 4. SharePoint-Konfiguration und manueller Import vorbereiten
- [x] Eine Beispieldatei wie `dashboards/config/taiki-mobile.example.json` mit neutralen Platzhaltern anlegen.
- [x] Konfigurierbare Verweise auf Bibliotheken oder Ansichten als Struktur dokumentieren.
- [x] Keine realen URLs, Tokens, Zugangsdaten oder vertraulichen Tenant-Informationen committen.
- [x] Klar dokumentieren: SharePoint-Berechtigungen müssen später unabhängig von der UI durchgesetzt werden.
- [x] Keine produktiven Lese-/Schreibzugriffe aus dem statischen Frontend implementieren.
- [x] Testordner `Shared Documents/My` als manuellen Importpfad dokumentieren.
- [x] Testdatei `TEST-001_Testmanagement_Lifecycle_v3.json` auf gültige Struktur und rein fiktive Testdaten prüfen.
- [x] Anleitung ergänzen: Datei in SharePoint öffnen, herunterladen und lokal in den Prototyp importieren.
- [x] Kein automatischer SharePoint-Zugriff, keine Entra-App-Registrierung und kein Browser-OAuth in der ersten Teststufe.
- [x] Automatische Read-only-Anbindung über SharePoint REST/SPFx als spätere Evaluationsstufe dokumentieren.

### 5. Mobile Qualität und Barrierefreiheit prüfen
- [ ] Layout bei 320 px bis Tabletbreite prüfen und horizontales Scrollen vermeiden.
- [ ] Touch-Ziele ausreichend groß gestalten und Abstände für Touch-Bedienung vorsehen.
- [ ] Kontrast, Tastaturbedienung, Fokuszustände und Screenreader-Beschriftungen prüfen.
- [ ] Status nicht ausschließlich über Farbe kommunizieren.
- [ ] Hoch- und Querformat sowie lange Titel und Inhalte testen.

### 6. Automatisierte Tests
- [x] Bestehende Python-`unittest`-Suiten für Controller-, Schema-, Skill- und Integrationstests als CI-Basis berücksichtigen.
- [ ] Testgrenzen zwischen `unittest`, den bestehenden Karate-UI-Smoke-Tests und neuen Robot-Framework-Akzeptanztests festlegen.
- [ ] Robot-Framework-Pilot für einen fachlichen Lifecycle-End-to-End-Ablauf erstellen; RobotCode für Erstellung und Ausführung in VS Code nutzen.
- [ ] Robot-Framework-Testlauf und Berichte nach erfolgreichem Pilot in CI integrieren.

### 7. Dokumentation und Review
- [x] Kurze Anleitung zur lokalen Nutzung ergänzen.
- [x] Zweck, Umfang, Beispieldaten und Einschränkungen dokumentieren.
- [x] Konfiguration mit Platzhaltern und künftige SharePoint-Anbindung beschreiben.
- [x] Screenshots oder eine kurze Demo-Beschreibung für den Pull Request erstellen.
- [x] HTML-Datei und Dokumentation gegen den bestehenden TAIKI-Inhalt auf Konsistenz prüfen.
- [ ] Pull Request gegen `main` erstellen und Review abwarten.

## Nicht Bestandteil dieses ersten Prototyps

- Prince-/PDF-Ausgabe
- Produktive SharePoint-Integration oder Authentifizierung
- Backend, Datenbank oder produktive Persistenz
- Echte Tenant-, Kunden- oder Personendaten
- PWA-Installation und Offline-Synchronisierung
- Automatisierte Ausführung echter PMO-Agenten
- Automatisches Lesen oder Schreiben von SharePoint-Dokumentbibliotheken

## Akzeptarte

- [x] Die HTML-Datei lässt sich lokal direkt im Browser öffnen.
- [ ] Die Oberfläche ist auf üblichen Smartphone-Breiten bedienbar und benötigt kein horizontales Tabellen-Scrolling.
- [x] Die zentralen TAIKI-Bereiche Lifecycle, Artefakte, Evidence, Risiken und Gates sind im Prototyp nachvollziehbar.
- [x] Alle angezeigten Daten sind erkennbar fiktiv.
- [x] Es befinden sich keine Secrets oder produktiven SharePoint-Links im Repository.
- [x] Die vorbereitete Konfiguration ist nur ein Muster und löst keine produktiven Zugriffe aus.
- [x] Eine lokale oder aus SharePoint heruntergeladene JSON-Testdatei kann im Prototyp importiert werden.
- [x] Ungültige JSON-Dateien werden sicher abgefangen und mit einer verständlichen Fehlermeldung behandelt.
- [x] Einschränkungen und nächste Schritte sind dokumentiert.
