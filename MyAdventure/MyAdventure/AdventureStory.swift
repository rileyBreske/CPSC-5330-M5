//
//  AdventureStory.swift
//  MyAdventure
//
//  Model for Adventure Story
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
        // Node 0 - Start
        AdventureNode(
            storyText: "You discover an ancient map leading to the Lost Temple of Aztlan, hidden deep in the jungle. Legend says it holds unimaginable treasures, but many who entered never returned.",
            choice1: "🚁 Hire a helicopter pilot to fly over the jungle",
            choice2: "🥾 Trek through the jungle with a local guide",
            choice1Destination: 1,
            choice2Destination: 2
        ),
        // Node 1 - Helicopter path (Layer 2)
        AdventureNode(
            storyText: "The helicopter drops you at the temple entrance. You see two passages: one glowing with golden light, another covered in warning symbols.",
            choice1: "✨ Follow the golden light",
            choice2: "⚠️ Investigate the warning symbols",
            choice1Destination: 3,
            choice2Destination: 4
        ),
        // Node 2 - Jungle trek path (Layer 2)
        AdventureNode(
            storyText: "Your guide leads you to a hidden entrance. Inside, you find a chamber with two paths: one has fresh footprints, the other has ancient carvings.",
            choice1: "👣 Follow the fresh footprints",
            choice2: "🗿 Study the ancient carvings",
            choice1Destination: 5,
            choice2Destination: 6
        ),
        // Node 3 - Golden light (Layer 3 - FAIL)
        AdventureNode(
            storyText: "The golden light was a trap! The floor collapses beneath you. You fall into a pit of ancient traps. Your adventure ends here.",
            isEnding: true,
            isSuccessful: false
        ),
        // Node 4 - Warning symbols (Layer 3)
        AdventureNode(
            storyText: "The warning symbols reveal a secret mechanism. You solve the puzzle and discover a hidden chamber filled with gold and artifacts!",
            choice1: "💎 Take the large golden idol",
            choice2: "📜 Take only the ancient scrolls",
            choice1Destination: 7,
            choice2Destination: 8
        ),
        // Node 5 - Footprints (Layer 3)
        AdventureNode(
            storyText: "The footprints belong to treasure hunters who triggered a deadly trap. You barely escape as the ceiling begins to collapse!",
            choice1: "🏃 Run back the way you came",
            choice2: "🧗 Climb up through a crack in the wall",
            choice1Destination: 9,
            choice2Destination: 10
        ),
        // Node 6 - Ancient carvings (Layer 3 - SUCCESS)
        AdventureNode(
            storyText: "The carvings tell the story of the temple's guardians. You perform the ritual described and the temple reveals its treasures to you safely!",
            isEnding: true,
            isSuccessful: true
        ),
        // Node 7 - Golden idol (Layer 4 - FAIL)
        AdventureNode(
            storyText: "As you grab the idol, a massive boulder starts rolling toward you! You run as fast as you can but the boulder catches up. Your adventure ends here.",
            isEnding: true,
            isSuccessful: false
        ),
        // Node 8 - Ancient scrolls (Layer 4 - SUCCESS)
        AdventureNode(
            storyText: "You wisely take only the scrolls. The temple's spirits recognize your respect and guide you safely out with ancient knowledge worth more than gold!",
            isEnding: true,
            isSuccessful: true
        ),
        // Node 9 - Run back (Layer 4 - FAIL)
        AdventureNode(
            storyText: "You get trapped in the collapsing tunnel. Your adventure ends here.",
            isEnding: true,
            isSuccessful: false
        ),
        // Node 10 - Climb up (Layer 4 - SUCCESS)
        AdventureNode(
            storyText: "You climb through the crack and find yourself in the temple's treasure vault! You collect the treasures and escape safely through a hidden exit!",
            isEnding: true,
            isSuccessful: true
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
