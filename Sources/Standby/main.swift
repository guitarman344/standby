import AppKit

/// Testo nella lingua del Mac: italiano se è la lingua preferita, altrimenti inglese.
let isItalian = Locale.preferredLanguages.first?.lowercased().hasPrefix("it") ?? true
func tr(_ it: String, _ en: String) -> String { isItalian ? it : en }

/// Comandi di risparmio energia di macOS (non servono permessi di amministratore).
enum Power {
    static func pmset(_ args: [String]) {
        let p = Process()
        p.executableURL = URL(fileURLWithPath: "/usr/bin/pmset")
        p.arguments = args
        p.standardOutput = Pipe()
        p.standardError = Pipe()
        try? p.run()
    }

    /// Mette il Mac in stop (come  > Stop).
    static func sleepNow() { pmset(["sleepnow"]) }

    /// Spegne solo lo schermo; il Mac resta acceso.
    static func displaySleepNow() { pmset(["displaysleepnow"]) }
}

final class AppDelegate: NSObject, NSApplicationDelegate {
    private var item: NSStatusItem!
    private let menu = NSMenu()

    func applicationDidFinishLaunching(_ notification: Notification) {
        item = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        if let button = item.button {
            let image = NSImage(systemSymbolName: "moon.zzz", accessibilityDescription: tr("Metti in stop", "Sleep now"))
            image?.isTemplate = true
            button.image = image
            button.toolTip = tr("Clic: metti il Mac in stop (clic destro per il menu)", "Click: put the Mac to sleep (right-click for the menu)")
            button.target = self
            button.action = #selector(clicked(_:))
            button.sendAction(on: [.leftMouseUp, .rightMouseUp])
        }

        let sleep = NSMenuItem(title: tr("Metti in stop", "Sleep now"), action: #selector(sleepNow), keyEquivalent: "")
        sleep.target = self
        menu.addItem(sleep)
        let display = NSMenuItem(title: tr("Spegni solo lo schermo", "Turn off display only"), action: #selector(displayOff), keyEquivalent: "")
        display.target = self
        menu.addItem(display)
        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: tr("Esci da Standby", "Quit Standby"), action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))
    }

    @objc private func clicked(_ sender: NSStatusBarButton) {
        let event = NSApp.currentEvent
        if event?.type == .rightMouseUp || event?.modifierFlags.contains(.control) == true {
            item.menu = menu
            item.button?.performClick(nil)
            item.menu = nil
        } else {
            sleepNow()
        }
    }

    /// Breve attesa così il clic viene rilasciato prima dello stop.
    @objc private func sleepNow() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { Power.sleepNow() }
    }

    @objc private func displayOff() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { Power.displaySleepNow() }
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
