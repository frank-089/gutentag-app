# Guten Tag App

## Web App

Eine einfache Web-App, die auf Knopfdruck **"Guten Tag!"** anzeigt.

### Verwendung

Öffne `index.html` in einem Browser und drücke den Button.

---

## PhotoSender – iOS App

Eine SwiftUI-App für iPhone, die auf Knopfdruck ein Foto mit der Kamera aufnimmt und es per iMessage an eine vordefinierte Telefonnummer sendet.

### Funktionen

- **Ein-Knopf-Bedienung**: Foto aufnehmen und direkt per iMessage versenden
- **Kamera-Integration**: Nutzt die iPhone-Kamera über `UIImagePickerController`
- **iMessage-Versand**: Öffnet den Nachrichten-Composer mit dem Foto als Anhang, vorausgefüllt mit der Empfängernummer

### Voraussetzungen

- Xcode 15+ auf macOS
- iPhone mit iOS 17+ (Kamera und iMessage funktionieren nicht im Simulator)
- Apple Developer Account (zum Testen auf dem Gerät)

### Projekt öffnen

1. Öffne `PhotoSender.xcodeproj` in Xcode
2. Wähle dein iPhone als Zielgerät
3. Passe ggf. das Team unter *Signing & Capabilities* an
4. Baue und starte die App auf dem Gerät (⌘R)

### Ablauf

1. Tippe auf **„Foto aufnehmen & senden"**
2. Die Kamera öffnet sich – nimm ein Foto auf
3. Der iMessage-Composer öffnet sich mit dem Foto und der Empfängernummer
4. Tippe auf **Senden**

### Hinweis

iOS erlaubt aus Sicherheitsgründen keinen vollautomatischen Nachrichtenversand. Der letzte Schritt (Senden-Knopf drücken) muss vom Benutzer bestätigt werden.
