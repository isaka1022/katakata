import Cocoa
import AVFoundation

enum SoundProfile {
    case system // Standard macOS sounds
    case typewriter // Concept for later or mapped to system sounds
}

class SoundManager {
    static let shared = SoundManager()
    
    var currentProfile: SoundProfile = .system
    
    // Quick system sound mapping
    // NSSound names: "Tink", "Pop", "Morse", "Purr", "Hero", "Submarine"
    
    private init() {}
    
    func playSound(keyCode: Int64) {
        // Simple mapping based on key code for variety
        // 49 = Space, 36 = Enter, 51 = Delete
        
        let soundName: String
        
        switch currentProfile {
        case .system:
            switch keyCode {
            case 36: // Enter
                soundName = "Submarine" 
            case 49: // Space
                soundName = "Morse"
            case 51: // Backspace
                soundName = "Pop"
            default:
                soundName = "Tink"
            }
        case .typewriter:
             // Placeholder for a different set
            soundName = "Pop" 
        }

        NSSound(named: soundName)?.play()
    }
}
