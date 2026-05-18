//
//  ViewController.swift
//  basCalculator
//
//  Created by Srishti s Sindgi on 02/02/26.
//

import UIKit

class ViewController: UIViewController {
    var numberOnScreen:Double = 0;
    var previousNumber:Double = 0;
    var performingMath = false;
    var operation = 0;
    
    @IBOutlet weak var label: UILabel!
    
    @IBAction func operators(_ sender: UIButton)
    {
        if label.text != "" && sender.tag != 11 && sender.tag != 16
        {
            previousNumber = Double(label.text!)!
            if sender.tag == 12 //divide
            {
                label.text = "/";
            }
            else if sender.tag == 13 //multiply
            {
                label.text = "*";
            }
            else if sender.tag == 14 //divide
            {
                label.text = "-";
            }
            else if sender.tag == 15 //divide
            {
                label.text = "+";
            }
            operation = sender.tag;
            performingMath = true;
        }
        else if sender.tag == 16
        {
            if operation == 12
            {
                label.text = String(previousNumber / numberOnScreen)
            }
            else if operation == 13
            {
                label.text = String(previousNumber * numberOnScreen)
            }
            else if operation == 14
            {
                label.text = String(previousNumber - numberOnScreen)
            }
            if operation == 15
            {
                label.text = String(previousNumber + numberOnScreen)
            }
        }
        else if sender.tag == 11
        {
            label.text = ""
            numberOnScreen = 0;
            previousNumber = 0;
            //performingMath = false;
            operation = 0
        }
    }
    
    
    @IBAction func numbers(_ sender: UIButton)
    {
        if performingMath == true
        {
            label.text =  String(sender.tag-1)
            numberOnScreen = Double(label.text!)!
            performingMath = false
        }
        else
        {
            label.text = label.text! + String(sender.tag-1)
            numberOnScreen = Double(label.text!)!
        }
    }
    
    
    
    
    

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

