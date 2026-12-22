//
//  ViewController.swift
//  UIKitTutorial
//
//  Created by Maliki Sreeja Reddy on 12/16/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var primaryButton: UIButton!
    @IBOutlet weak var greetingLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        view.backgroundColor = .systemMint
        
    }
    
    func greetUser(_ name: String){
        greetingLabel.text = "Hello! \(name)."
    }
    @IBAction func buttonTapped(_ sender: Any) {
        greetUser("Sreeja")
        view.backgroundColor = .systemTeal
    }
    

}

