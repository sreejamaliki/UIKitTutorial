//
//  TextFieldViewController.swift
//  UIKitTutorial
//
//  Created by Maliki Sreeja Reddy on 12/17/26.
//

import UIKit

class TextFieldViewController: UIViewController {
    private var textField : UITextField = {
        let tf = UITextField()
        tf.placeholder = "Search..."
        tf.font = UIFont.systemFont(ofSize: 14)
      //  tf.textAlignment = .center
        tf.keyboardType = .emailAddress
        tf.borderStyle = .roundedRect
        tf.returnKeyType = .search
        return tf
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        textField.delegate = self
        
        view.addSubview(textField)
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        textField.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
        textField.widthAnchor.constraint(equalToConstant: view.frame.width - 64).isActive = true
        

        // Do any additional setup after loading the view.
    }
   
}

extension TextFieldViewController : UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        return true
    }
}
#Preview {
    TextFieldViewController()
}
