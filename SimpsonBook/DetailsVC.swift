//
//  DetailsVC.swift
//  SimpsonBook
//
//  Created by Ayşe Berra Ömeroğlu on 17.08.2026.
//

import UIKit

class DetailsVC: UIViewController {
    @IBOutlet weak var imageView: UIImageView!
    
    @IBOutlet weak var nameeLabel: UILabel!
    
    @IBOutlet weak var jobLabel: UILabel!
    var selectedSimpson: Simpson?
    override func viewDidLoad() {
        super.viewDidLoad()
        nameeLabel.text = selectedSimpson?.name
        jobLabel.text = selectedSimpson?.job
        imageView.image = selectedSimpson?.image 

        // Do any additional setup after loading the view.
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
