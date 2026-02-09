//
//  ViewController.swift
//  MyAdventure
//
//  Created by Riley Breske on 2/8/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var storyLabel: UILabel!
    @IBOutlet weak var choice1Button: UIButton!
    @IBOutlet weak var choice2Button: UIButton!
    @IBOutlet weak var resultLabel: UILabel!
    @IBOutlet weak var restartButton: UIButton!

    private var adventureStory = AdventureStory()

    override func viewDidLoad() {
        super.viewDidLoad()

        if let descriptor = UIFont.systemFont(ofSize: 32, weight: .bold)
            .fontDescriptor.withDesign(.rounded) {
            titleLabel.font = UIFont(descriptor: descriptor, size: 32)
        }

        storyLabel.superview?.clipsToBounds = true

        for button in [choice1Button, choice2Button, restartButton] {
            button?.clipsToBounds = true
            button?.titleLabel?.numberOfLines = 0
            button?.titleLabel?.textAlignment = .center
        }

        resultLabel.isHidden = true
        restartButton.isHidden = true
        updateUI(animated: false)
    }

    @IBAction func choice1ButtonTapped(_ sender: UIButton) {
        adventureStory.makeChoice(choice: 1)
        updateUI(animated: true)
        animateButton(sender)
    }

    @IBAction func choice2ButtonTapped(_ sender: UIButton) {
        adventureStory.makeChoice(choice: 2)
        updateUI(animated: true)
        animateButton(sender)
    }

    @IBAction func restartButtonTapped(_ sender: UIButton) {
        adventureStory.restart()
        updateUI(animated: true)
        animateButton(sender)
    }

    private func updateUI(animated: Bool) {
        let currentNode = adventureStory.getCurrentNode()

        let applyChanges = {
            self.storyLabel.text = currentNode.storyText

            if currentNode.isEnding {
                self.choice1Button.isHidden = true
                self.choice2Button.isHidden = true
                self.resultLabel.isHidden = false
                self.restartButton.isHidden = false

                if let success = currentNode.isSuccessful {
                    self.resultLabel.text = success ? "🎉 SUCCESS! 🎉" : "💀 GAME OVER 💀"
                    self.resultLabel.textColor = success ? .systemGreen : .systemRed
                    let tint: UIColor = success ? .systemGreen : .systemRed
                    self.view.backgroundColor = tint.withAlphaComponent(0.08)
                }
            } else {
                self.choice1Button.isHidden = false
                self.choice2Button.isHidden = false
                self.resultLabel.isHidden = true
                self.restartButton.isHidden = true
                self.view.backgroundColor = .systemBackground

                if let text = currentNode.choice1 {
                    self.choice1Button.setTitle(text, for: .normal)
                }
                if let text = currentNode.choice2 {
                    self.choice2Button.setTitle(text, for: .normal)
                }
            }
        }

        if animated {
            UIView.transition(with: storyLabel.superview ?? storyLabel,
                              duration: 0.25,
                              options: .transitionCrossDissolve,
                              animations: applyChanges)
        } else {
            applyChanges()
        }

        scrollView.setContentOffset(.zero, animated: animated)
    }

    private func animateButton(_ button: UIButton) {
        UIView.animate(withDuration: 0.1, animations: {
            button.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                button.transform = .identity
            }
        }
    }
}
