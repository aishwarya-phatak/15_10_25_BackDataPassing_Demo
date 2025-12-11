//
//  ViewController.swift
//  15_10_25_BackDataPassing_Demo
//
//  Created by Vishal Jagtap on 11/12/25.
//

import UIKit

class ViewController: UIViewController,BackDataPassingProtocol{

    @IBOutlet weak var usernameLabel: UILabel!
    var reuseIdentifierSecondViewController = "SecondViewController"
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
    }
    
    @IBAction func btnNextClicked(_ sender: Any) {
        let secondViewController = self.storyboard?.instantiateViewController(identifier: reuseIdentifierSecondViewController) as! SecondViewController
        
        secondViewController.delegate1 = self
        navigationController?.pushViewController(secondViewController, animated: true)
    }
    
    func backDataPass(username: String) {
        self.usernameLabel.text = username
    }
}
