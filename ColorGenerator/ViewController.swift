//
//  ViewController.swift
//  ColorGenerator
//
//  Created by Rania Arbash on 2025-09-22.
//

import UIKit

class ViewController: UIViewController {

    var red = 0.0 , green = 0.0, blue = 0.0
    var finalColor = UIColor(red: 0, green: 0, blue: 0, alpha: 1)
    @IBOutlet weak var colorView: UIView!
    
    @IBOutlet weak var colorLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    func updateColor(){
        red = max(0,min(red,255))
        green = max (0,min(green,255))
        blue = max (0,min(blue,255))
        finalColor = UIColor(red: red/255, green: green/255, blue: blue/255, alpha: 1)
        colorView.backgroundColor = finalColor
        colorLabel.text = "\(red)-\(green)-\(blue)"
    }
    
    @IBAction func addRed(_ sender: Any) {
        red += 10
        updateColor()
    }
    
    @IBAction func subRed(_ sender: Any) {
        red -= 10
        updateColor()
    }
 
    
    @IBAction func addGreen(_ sender: Any) {
        green += 10
        updateColor()
      
    }
    
    @IBAction func subGreen(_ sender: Any) {
        green -= 10
        updateColor()
       
    }
    
    @IBAction func addBlue(_ sender: Any) {
        blue += 10
        updateColor()
    }
    
    
    @IBAction func subBlue(_ sender: Any) {
        blue -= 10
        updateColor()
    }
    
    
}

