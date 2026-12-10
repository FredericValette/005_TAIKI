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
- [ ] Lade-, Leer-, Fehler- und Bestätigungszustände ergänzen.

### 3. Prototyp-Interaktionen umsetzen
- [x] Navigation zwischen den Hauptansichten ermöglichen.
- [x] Lifecycle-Schritte und Artefaktdetails aufrufbar machen.
- [x] Beispielhafte Filterung und Suche ergänzen.
- [x] Nicht-produktive Aktionen wie Statuswechsel oder Sync-Simulation klar als Demo kennzeichnen.
- [x] Optional JSON-Export für die fiktiven Prototypdaten ergänzen.
- [x] Falls Browser-Speicher genutzt wird, darauf hinweisen und nur Beispieldaten speichern.

### 4. SharePoint-Konfiguration vorbereiten (noch ohne Integration)
- [x] Eine Beispieldatei wie `dashboards/config/taiki-mobile.example.json` mit neutralen Platzhaltern anlegen.
- [x] Konfigurierbare Verweise auf Bibliotheken oder Ansichten als Struktur dokumentieren.
- [x] Keine realen URLs, Tokens, Zugangsdaten oder vertraulichen Tenant-Informationen committen.
- [x] Klar dokumentieren: SharePoint-Berechtigungen müssen später unabhängig von der UI durchgesetzt werden.
- [x] Keine produktiven Lese-/Schreibzugriffe aus dem statischen Frontend implementieren.

### 5. Mobile Qualität und Barrierefreiheit prüfen
- [ ] Layout bei 320 px bis Tabletbreite prüfen und horizontales Scrollen vermeiden.
- [ ] Touch-Ziele ausreichend groß gestalten und Abstände für Touch-Bedienung vorsehen.
- [ ] Kontrast, Tastaturbedienung, Fokuszustände und Screenreader-Beschriftungen prüfen.
- [ ] Status nicht ausschließlich über Farbe kommunizieren.
- [ ] Hoch- und Querformat sowie lange Titel und Inhalte testen.

### 6. Dokumentation und Review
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

## Akzeptanzkriterien

- [x] Die HTML-Datei lässt sich lokal direkt im Browser öffnen.
- [ ] Die Oberfläche ist auf üblichen Smartphone-Breiten bedienbar und benötigt kein horizontales Tabellen-Scrolling.
- [x] Die zentralen TAIKI-Bereiche Lifecycle, Artefakte, Evidence, Risiken und Gates sind im Prototyp nachvollziehbar.
- [x] Alle angezeigten Daten sind erkennbar fiktiv.
- [x] Es befinden sich keine Secrets oder produktiven SharePoint-Links im Repository.
- [x] Die vorbereitete Konfiguration ist nur ein Muster und löst keine produktiven Zugriffe aus.
- [x] Einschränkungen und nächste Schritte sind dokumentiert.
