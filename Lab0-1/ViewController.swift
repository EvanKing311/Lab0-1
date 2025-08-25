//
//  ViewController.swift
//  Lab0-1
//
//  Created by Evan King on 8/24/25.
//

import UIKit

class ViewController: UIViewController {
    //Connections
    @IBOutlet weak var firstNameTextField: UITextField!
    @IBOutlet weak var lastNameField: UITextField!
    @IBOutlet weak var schoolNameField: UITextField!
    @IBOutlet weak var yearSegmentedController: UISegmentedControl!
    @IBOutlet weak var numberOfPets: UILabel!
    
    @IBAction func stepperDidChange(_ sender: UIStepper) {
        numberOfPets.text = "\(Int(sender.value))"
    }
    
    @IBOutlet weak var morePetsStepper: UIStepper!
    @IBOutlet weak var morePetsSwitch: UISwitch!
    
    //Year Control and Introduction
    @IBAction func introduceSelfDidTapped(_ sender: UIButton) {
        let year = yearSegmentedController.titleForSegment(at: yearSegmentedController.selectedSegmentIndex)
        let introduction = "My name is \(firstNameTextField.text!) \(lastNameField.text!) and I am going to \(schoolNameField.text!).I am currently in my \(year!) year and I own \(numberOfPets.text!) pets. It is \(morePetsSwitch.isOn) that I want more pets."
        print(introduction)
        let alertController = UIAlertController(title: "My Introduction", message: introduction, preferredStyle: .alert)
        
        let action = UIAlertAction(title: "Nice to meet you!", style: .default, handler: nil)
        
        alertController.addAction(action)
        present(alertController, animated: true, completion: nil)    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

