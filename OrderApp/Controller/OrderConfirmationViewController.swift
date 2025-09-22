//
//  OrderConfirmationViewController.swift
//  OrderApp
//
//  Created by user285102 on 9/13/25.
//

import UIKit

class OrderConfirmationViewController: UIViewController {

    
    @IBOutlet weak var confirmationLabel: UILabel!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        confirmationLabel.text="Thank you for your order! your wait time is aproximately\(minutesToPrepare)minutes"
        // Do any additional setup after loading the view.
    }
    
    let minutesToPrepare: Int
        
        init?(coder: NSCoder, minutesToPrepare: Int) {
            self.minutesToPrepare = minutesToPrepare
            super.init(coder: coder)
        }
        
        required init?(coder: NSCoder) {
            fatalError("init(coder:) has not been implemented")
        }
    
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
