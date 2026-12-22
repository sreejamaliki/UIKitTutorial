//
//  ButtonViewController.swift
//  UIKitTutorial
//
//  Created by Maliki Sreeja Reddy on 12/16/26.
//

import UIKit

class ButtonViewController: UIViewController {
    
    private var showNameButton : UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Show Name", for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 15)
        button.setTitleColor(.white, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
        
    }()
    
    private var nameLabel : UILabel = {
       let label = UILabel()
        label.text = "This is the Name"
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        label.isHidden = true
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        showNameButton.addTarget(self, action: #selector(showNameTapped), for: .touchUpInside)
        
        
        
        view.addSubview(showNameButton)
        showNameButton.widthAnchor.constraint(equalToConstant: 250).isActive = true
        showNameButton.heightAnchor.constraint(equalToConstant: 45).isActive = true
        showNameButton.backgroundColor = .systemBlue
        showNameButton.layer.cornerRadius = 10
        showNameButton.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        showNameButton.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
        
        
        
        view.addSubview(nameLabel)
        nameLabel.topAnchor.constraint(equalTo: showNameButton.bottomAnchor, constant: 20).isActive = true
        nameLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        
       

        // Do any additional setup after loading the view.
    }
    @objc
     func showNameTapped () {
         
         nameLabel.isHidden.toggle()
         let title = nameLabel.isHidden ? "Show Name" : "Hide Name"
         showNameButton.setTitle(title, for: .normal)
          
     }

}

#Preview {
    ButtonViewController()
}
