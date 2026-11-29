# Urlaubs- und Abwesenheitsverwaltung – Mobile App (Flutter)

**Sommerpraktikum Mobile Entwicklung · Ouerkema-Tech Innovation, Médenine (Tunesien) · 2024**

Front-End einer mobilen App für einen Kunden des Unternehmens. Die Mitarbeitenden des Kunden nutzten bisher eine Website zur Urlaubsverwaltung, die auf Smartphones kaum bedienbar war. Ziel war eine mobile App mit denselben Funktionen und einer für Smartphones optimierten Oberfläche.

## Funktionen

**Login**
- Anmeldung mit E-Mail und Passwort
- Passwortfeld geschützt (`obscureText`)

**Abwesenheitskalender („Meine Abwesenheiten")**
- Interaktiver Kalender mit Ansicht über eine Woche, zwei Wochen oder einen Monat
- Hervorhebung des aktuellen Tages
- Direkter Zugang zum Urlaubsantrag über den Button „Urlaub beantragen"

**Formular für Urlaubsanträge**
- Auswahl der Urlaubsart per Dropdown: bezahlter Urlaub, unbezahlter Urlaub, Krankheitsurlaub
- Eingabe von Start- und Enddatum (Format TT/MM/JJJJ, numerische Tastatur)
- Option für halbe Tage (vormittags oder nachmittags)

## Technologien

Flutter · Dart · Android Studio · Android Emulator · VS Code · Flutter DevTools · Git/GitHub

## Projektstruktur

```
├── lib/            # Quellcode der App (Bildschirme und Logik)
├── images/         # Bilder und Grafiken
├── test/           # Tests
├── android/ ios/ web/ windows/ linux/ macos/   # Plattformspezifische Dateien (von Flutter generiert)
└── pubspec.yaml    # Abhängigkeiten
```

## Starten

Voraussetzung: Flutter SDK und ein Android-Emulator oder Gerät.

```bash
git clone https://github.com/hedirmetiyar-web/Praktikum-Mobile-Entwicklung.git
cd Praktikum-Mobile-Entwicklung
flutter pub get
flutter run
```

## Autorin

**Hedir Metiyar** · Böblingen · hedirmetiyar@gmail.com
