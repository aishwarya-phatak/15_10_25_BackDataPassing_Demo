//
//  SecondViewController.swift
//  15_10_25_BackDataPassing_Demo
//
//  Created by Vishal Jagtap on 11/12/25.
//

import UIKit

class SecondViewController: UIViewController {
    
    @IBOutlet weak var usernameTextField: UITextField!
    var delegate1 : BackDataPassingProtocol?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    @IBAction func btnBackClicked(_ sender: Any) {
        let extractedUsername = self.usernameTextField.text
        guard let delegateProperty = delegate1 else {
            return
        }
        
        delegateProperty.backDataPass(username: extractedUsername ?? "Default Name")
        self.navigationController?.popViewController(animated: true)
    }
}
