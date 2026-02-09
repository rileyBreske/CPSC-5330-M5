//
//  AdventureStory.swift
//  MyAdventure
//
//  Created by Riley Breske on 2/8/26.
//

import Foundation

struct AdventureNode {
    let storyText: String
    let choice1: String?
    let choice2: String?
    let choice1Destination: Int?
    let choice2Destination: Int?
    let isEnding: Bool
    let isSuccessful: Bool?

    init(storyText: String, choice1: String? = nil, choice2: String? = nil,
         choice1Destination: Int? = nil, choice2Destination: Int? = nil,
         isEnding: Bool = false, isSuccessful: Bool? = nil) {
        self.storyText = storyText
        self.choice1 = choice1
        self.choice2 = choice2
        self.choice1Destination = choice1Destination
        self.choice2Destination = choice2Destination
        self.isEnding = isEnding
        self.isSuccessful = isSuccessful
    }
}

class AdventureStory {
    var currentNodeIndex: Int = 0

    let storyNodes: [AdventureNode] = [
        // 0 - Start
        AdventureNode(
            storyText: "You wake up on the cold floor of an abandoned space station. Red emergency lights pulse overhead and a broken intercom crackles with static. Through the viewport you can see Earth — impossibly far away. The last thing you remember is volunteering for a deep-space survey mission.",
            choice1: "🖥️ Check the station's main terminal",
            choice2: "🚪 Head toward the airlock corridor",
            choice1Destination: 1,
            choice2Destination: 2
        ),
        // 1 - Terminal
        AdventureNode(
            storyText: "The terminal flickers to life. Ship logs reveal that the crew evacuated weeks ago after a reactor malfunction. One escape pod remains docked in Bay 7, but the reactor is approaching critical meltdown. A blinking alert reads: 'COOLANT SYSTEM OVERRIDE AVAILABLE.'",
            choice1: "🧊 Attempt the coolant override",
            choice2: "🚀 Rush to Bay 7 for the escape pod",
            choice1Destination: 3,
            choice2Destination: 4
        ),
        // 2 - Airlock corridor
        AdventureNode(
            storyText: "The corridor is dark and sections of the hull have buckled inward. You find a sealed bulkhead door with two options: a maintenance shaft running below the floor, or a decompression warning on the door itself with an override keypad.",
            choice1: "🔧 Crawl through the maintenance shaft",
            choice2: "🔢 Try the override keypad",
            choice1Destination: 5,
            choice2Destination: 6
        ),
        // 3 - Coolant override
        AdventureNode(
            storyText: "You reroute the coolant lines and the reactor temperature begins to drop. The station stabilizes. With the immediate danger gone you have time to send a distress signal. Within hours, a rescue shuttle locks onto your beacon. You're going home.",
            isEnding: true,
            isSuccessful: true
        ),
        // 4 - Rush to Bay 7
        AdventureNode(
            storyText: "You sprint through the station's winding halls and reach Bay 7. The escape pod is there but its navigation computer is fried. You can launch manually and hope for the best, or take a few minutes to patch the nav system using spare parts from the bay.",
            choice1: "🎯 Launch manually — no time to waste",
            choice2: "🛠️ Patch the navigation system first",
            choice1Destination: 7,
            choice2Destination: 8
        ),
        // 5 - Maintenance shaft
        AdventureNode(
            storyText: "You squeeze through the cramped shaft. Halfway through, you hear a loud groaning of metal. The section behind you collapses, but you pull yourself into a pressurized cargo bay. Inside you find an emergency survival kit and a short-range transmitter.",
            choice1: "📡 Broadcast an SOS on all frequencies",
            choice2: "🔍 Search the cargo bay for another way out",
            choice1Destination: 9,
            choice2Destination: 10
        ),
        // 6 - Override keypad
        AdventureNode(
            storyText: "You punch in the factory default code. The bulkhead slides open — and the air rushes out. The section beyond was already decompressed. You're pulled into the vacuum before you can react.",
            isEnding: true,
            isSuccessful: false
        ),
        // 7 - Launch manually
        AdventureNode(
            storyText: "The pod launches clean, but without navigation you drift further from any shipping lane. Days pass. Your oxygen runs low and no one answers your radio calls. The stars are beautiful, but they're the last thing you see.",
            isEnding: true,
            isSuccessful: false
        ),
        // 8 - Patch nav system
        AdventureNode(
            storyText: "It takes precious minutes, but you splice the backup chip into the nav board. The system boots, locks onto the nearest relay station, and the pod launches on a perfect trajectory. Three days later you dock safely at Lunar Gateway.",
            isEnding: true,
            isSuccessful: true
        ),
        // 9 - Broadcast SOS
        AdventureNode(
            storyText: "Your signal bounces off a nearby relay satellite. A mining vessel picks it up and changes course. They dock with the station just as auxiliary power gives out. The miners pull you aboard, wrap you in a thermal blanket, and head for Earth.",
            isEnding: true,
            isSuccessful: true
        ),
        // 10 - Search cargo bay
        AdventureNode(
            storyText: "You find crates of supplies but no exit. The cargo bay doors only open to space. Without a suit, there's nowhere to go. The station's power finally dies and you're left in darkness, waiting for a rescue that never comes.",
            isEnding: true,
            isSuccessful: false
        )
    ]

    func getCurrentNode() -> AdventureNode {
        return storyNodes[currentNodeIndex]
    }

    func makeChoice(choice: Int) {
        let currentNode = getCurrentNode()
        if choice == 1, let destination = currentNode.choice1Destination {
            currentNodeIndex = destination
        } else if choice == 2, let destination = currentNode.choice2Destination {
            currentNodeIndex = destination
        }
    }

    func restart() {
        currentNodeIndex = 0
    }
}
