//
//  ViewController.swift
//  SimpsonBook
//
//  Created by Ayşe Berra Ömeroğlu on 17.08.2026.
//

import UIKit

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate{
    @IBOutlet weak var tableView: UITableView!
    var mySimpsons : [Simpson] = []
    var chosenSimpson: Simpson?
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        
        // Simpson Object
        
        let homer = Simpson(name: "Homer Simpson", job: "Nuclear Safety", image: UIImage(named:"homer")!)
        let marge = Simpson(name: "Marge Simpson", job: "House Wife", image: UIImage(named:"marge")!)
        let Bart = Simpson(name: "Bart Simpson", job: "Student", image: UIImage(named:"bart")!)
        let Lisa = Simpson(name: "Lisa Simpson", job: "Student", image: UIImage(named:"lisa")!)
        let Maggie = Simpson(name: "Maggie Simpson", job: "Baby", image: UIImage(named:"maggie")!)
        mySimpsons.append(homer)
        mySimpsons.append(marge)
        mySimpsons.append(Bart)
        mySimpsons.append(Lisa)
        mySimpsons.append(Maggie)
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return mySimpsons.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        cell.textLabel?.text = mySimpsons[indexPath.row].name
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        chosenSimpson = mySimpsons[indexPath.row]
        self.performSegue(withIdentifier: "toDetailsVC", sender: nil)
        
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toDetailsVC"{
            let destinationVC = segue.destination as! DetailsVC
            destinationVC.selectedSimpson = chosenSimpson
        }
    }


}

