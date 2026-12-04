# TAIKI Mobile-App-Prototyp – Aufgabenliste

**Status:** Planung  
**Branch:** `prototype/mobile-app-html`  
**Ausgangspunkt:** eigenständige, mobiloptimierte HTML-Datei; zunächst ohne Prince/PDF, Backend oder produktive SharePoint-Anbindung.

## Ziel

Einen leicht lokal ausführbaren Mobile-First-Prototyp für TAIKI erstellen. Die Bedienung soll den Lifecycle, Artefakte, Evidence Packs, Risiken und Quality Gates auf einem Smartphone verständlich machen. Es werden ausschließlich fiktive Beispieldaten verwendet.

## Aufgaben

### 1. Umfang und Datenmodell festlegen
- [ ] Mobile-Hauptansichten festlegen: Übersicht, Lifecycle, Artefakte, Evidence Pack, Risiken/Abweichungen und Quality Gates.
- [ ] Navigation und Nutzerabläufe für Smartphone definieren.
- [ ] Datenobjekte und Statuswerte aus der vorhandenen TAIKI-SPA prüfen und für den Prototyp reduzieren.
- [ ] Fiktive Beispieldaten erstellen; keine echten Personen-, Kunden- oder Projektdaten übernehmen.

### 2. Eigenständige HTML-Datei erstellen
- [ ] `dashboards/taiki-mobile-app-prototype.html` als einzelne HTML-Datei anlegen.
- [ ] Semantisches HTML und eingebettetes CSS/JavaScript verwenden; keine zusätzliche Build-Pipeline voraussetzen.
- [ ] Gestaltung an TAIKI anlehnen und eine klare, für Touch geeignete Mobile-Oberfläche entwickeln.
- [ ] Lifecycle als geführte, schrittweise Ansicht darstellen.
- [ ] Artefaktliste mit Suche/Filter und kompakter Detailansicht ergänzen.
- [ ] Evidence Pack mit Quelle, Messwert, Schwellenwert, Ergebnis und nachvollziehbaren Hinweisen darstellen.
- [ ] Risiken, Abweichungen und Gate-Readiness gut erkennbar darstellen.
- [ ] Lade-, Leer-, Fehler- und Bestätigungszustände ergänzen.

### 3. Prototyp-Interaktionen umsetzen
- [ ] Navigation zwischen den Hauptansichten ermöglichen.
- [ ] Lifecycle-Schritte und Artefaktdetails aufrufbar machen.
- [ ] Beispielhafte Filterung und Suche ergänzen.
- [ ] Nicht-produktive Aktionen wie Statuswechsel oder Sync-Simulation klar als Demo kennzeichnen.
- [ ] Optional JSON-Export für die fiktiven Prototypdaten ergänzen.
- [ ] Falls Browser-Speicher genutzt wird, darauf hinweisen und nur Beispieldaten speichern.

### 4. SharePoint-Konfiguration vorbereiten (noch ohne Integration)
- [ ] Eine Beispieldatei wie `dashboards/config/taiki-mobile.example.json` mit neutralen Platzhaltern anlegen.
- [ ] Konfigurierbare Verweise auf Bibliotheken oder Ansichten als Struktur dokumentieren.
- [ ] Keine realen URLs, Tokens, Zugangsdaten oder vertraulichen Tenant-Informationen committen.
- [ ] Klar dokumentieren: SharePoint-Berechtigungen müssen später unabhängig von der UI durchgesetzt werden.
- [ ] Keine produktiven Lese-/Schreibzugriffe aus dem statischen Frontend implementieren.

### 5. Mobile Qualität und Barrierefreiheit prüfen
- [ ] Layout bei 320 px bis Tabletbreite prüfen und horizontales Scrollen vermeiden.
- [ ] Touch-Ziele ausreichend groß gestalten und Abstände für Touch-Bedienung vorsehen.
- [ ] Kontrast, Tastaturbedienung, Fokuszustände und Screenreader-Beschriftungen prüfen.
- [ ] Status nicht ausschließlich über Farbe kommunizieren.
- [ ] Hoch- und Querformat sowie lange Titel und Inhalte testen.

### 6. Dokumentation und Review
- [ ] Kurze Anleitung zur lokalen Nutzung ergänzen.
- [ ] Zweck, Umfang, Beispieldaten und Einschränkungen dokumentieren.
- [ ] Konfiguration mit Platzhaltern und künftige SharePoint-Anbindung beschreiben.
- [ ] Screenshots oder eine kurze Demo-Beschreibung für den Pull Request erstellen.
- [ ] HTML-Datei und Dokumentation gegen den bestehenden TAIKI-Inhalt auf Konsistenz prüfen.
- [ ] Pull Request gegen `main` erstellen und Review abwarten.

## Nicht Bestandteil dieses ersten Prototyps

- Prince-/PDF-Ausgabe
- Produktive SharePoint-Integration oder Authentifizierung
- Backend, Datenbank oder produktive Persistenz
- Echte Tenant-, Kunden- oder Personendaten
- PWA-Installation und Offline-Synchronisierung
- Automatisierte Ausführung echter PMO-Agenten

## Akzeptanzkriterien

- [ ] Die HTML-Datei lässt sich lokal direkt im Browser öffnen.
- [ ] Die Oberfläche ist auf üblichen Smartphone-Breiten bedienbar und benötigt kein horizontales Tabellen-Scrolling.
- [ ] Die zentralen TAIKI-Bereiche Lifecycle, Artefakte, Evidence, Risiken und Gates sind im Prototyp nachvollziehbar.
- [ ] Alle angezeigten Daten sind erkennbar fiktiv.
- [ ] Es befinden sich keine Secrets oder produktiven SharePoint-Links im Repository.
- [ ] Die vorbereitete Konfiguration ist nur ein Muster und löst keine produktiven Zugriffe aus.
- [ ] Einschränkungen und nächste Schritte sind dokumentiert.
