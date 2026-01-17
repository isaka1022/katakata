import Cocoa

class AppDelegate: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem!
    
    func applicationDidFinishLaunching(_ aNotification: Notification) {
        // Setup Status Bar Item
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        if let button = statusItem.button {
            button.title = "🔊" // Simple icon for now
        }
        
        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "Quit Katakata", action: #selector(quit), keyEquivalent: "q"))
        menu.addItem(NSMenuItem.separator())
        
        let soundMenu = NSMenuItem(title: "Sound Profile", action: nil, keyEquivalent: "")
        let subMenu = NSMenu()
        
        subMenuItem(title: "System", profile: .system, menu: subMenu)
        subMenuItem(title: "Typewriter (Simulated)", profile: .typewriter, menu: subMenu)

        soundMenu.submenu = subMenu
        menu.addItem(soundMenu)
        
        statusItem.menu = menu
        
        // Check for permissions
        checkAccessibilityPermissions()
        
        // Start Listening
        KeyEventListener.shared.startListening()
    }

    func subMenuItem(title: String, profile: SoundProfile, menu: NSMenu) {
        let item = NSMenuItem(title: title, action: #selector(changeProfile(_:)), keyEquivalent: "")
        item.representedObject = profile
        item.state = (SoundManager.shared.currentProfile == profile) ? .on : .off
        item.target = self
        menu.addItem(item)
    }

    @objc func changeProfile(_ sender: NSMenuItem) {
        if let profile = sender.representedObject as? SoundProfile {
            SoundManager.shared.currentProfile = profile
            
            // Update UI state
            if let menu = sender.menu {
                for item in menu.items {
                    item.state = .off
                }
            }
            sender.state = .on
        }
    }
    
    func checkAccessibilityPermissions() {
        let options: [String: Any] = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true]
        let accessEnabled = AXIsProcessTrustedWithOptions(options as CFDictionary)
        
        if !accessEnabled {
            print("Accessibility permissions not granted. Please grant them in System Settings.")
        }
    }
    
    @objc func quit() {
        NSApplication.shared.terminate(self)
    }
}
