//
//  LabelsViewController.swift
//  UIKitTutorial
//
//  Created by Maliki Sreeja Reddy on 12/16/26.
//

import UIKit

class LabelsViewController: UIViewController {
    private var textLabel = UILabel()
    
    private var subtitleLabel : UILabel = {
       let label = UILabel()
        label.text = "This is the Subtitle"
        label.textColor = .gray
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        textLabel.text = "Hello World!"
        textLabel.font = UIFont.systemFont(ofSize: 20)
        view.addSubview(textLabel)
        textLabel.translatesAutoresizingMaskIntoConstraints = false
        textLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
        textLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        
        view.addSubview(subtitleLabel)
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.topAnchor.constraint(equalTo: textLabel.bottomAnchor, constant: 10).isActive = true
        subtitleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true

        // Do any additional setup after loading the view.
    }
    
}

#Preview {
    LabelsViewController()
}

