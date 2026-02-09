//
//  ViewController.swift
//  MyAdventure
//
//  Controller for Adventure Game
//

import UIKit

class ViewController: UIViewController {

    // MARK: - IBOutlets (Connected to Storyboard)
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var storyLabel: UILabel!
    @IBOutlet weak var choice1Button: UIButton!
    @IBOutlet weak var choice2Button: UIButton!
    @IBOutlet weak var resultLabel: UILabel!
    @IBOutlet weak var restartButton: UIButton!

    // MARK: - Properties (Model)
    private var adventureStory = AdventureStory()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupInitialState()
        updateUI()
    }

    // MARK: - Setup
    private func setupInitialState() {
        resultLabel.isHidden = true
        restartButton.isHidden = true
        choice1Button.titleLabel?.numberOfLines = 0
        choice1Button.titleLabel?.textAlignment = .center
        choice2Button.titleLabel?.numberOfLines = 0
        choice2Button.titleLabel?.textAlignment = .center
    }

    // MARK: - IBActions
    @IBAction func choice1ButtonTapped(_ sender: UIButton) {
        adventureStory.makeChoice(choice: 1)
        updateUI()
        addFeedbackAnimation(for: sender)
    }

    @IBAction func choice2ButtonTapped(_ sender: UIButton) {
        adventureStory.makeChoice(choice: 2)
        updateUI()
        addFeedbackAnimation(for: sender)
    }

    @IBAction func restartButtonTapped(_ sender: UIButton) {
        adventureStory.restart()
        updateUI()
        addFeedbackAnimation(for: sender)
    }

    // MARK: - Update UI
    private func updateUI() {
        let currentNode = adventureStory.getCurrentNode()
        storyLabel.text = currentNode.storyText

        if currentNode.isEnding {
            choice1Button.isHidden = true
            choice2Button.isHidden = true
            resultLabel.isHidden = false
            if let isSuccessful = currentNode.isSuccessful {
                if isSuccessful {
                    resultLabel.text = "🎉 SUCCESS! 🎉"
                    resultLabel.textColor = UIColor.systemGreen
                    view.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.1)
                } else {
                    resultLabel.text = "💀 GAME OVER 💀"
                    resultLabel.textColor = UIColor.systemRed
                    view.backgroundColor = UIColor.systemRed.withAlphaComponent(0.1)
                }
            }
            restartButton.isHidden = false
        } else {
            choice1Button.isHidden = false
            choice2Button.isHidden = false
            resultLabel.isHidden = true
            restartButton.isHidden = true
            view.backgroundColor = UIColor.systemBackground

            if let choice1Text = currentNode.choice1 {
                choice1Button.setTitle(choice1Text, for: .normal)
            }
            if let choice2Text = currentNode.choice2 {
                choice2Button.setTitle(choice2Text, for: .normal)
            }
        }

        scrollView.setContentOffset(.zero, animated: true)
    }

    // MARK: - Animations
    private func addFeedbackAnimation(for button: UIButton) {
        UIView.animate(withDuration: 0.1, animations: {
            button.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                button.transform = CGAffineTransform.identity
            }
        }
    }
}
