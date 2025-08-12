//
//  ViewController.swift
//  DemoSDK-App
//
//  Created by Mohit Singh on 11/08/25.
//

import UIKit
import DummySDK

class ViewController: UIViewController {
    
    let dummySDK = HelloWorld()

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        dummySDK.printThisBlokack()
        
        print(dummySDK.addNumber(a: 44, b: 45))
        
        let myView = DummyView(frame: CGRect(x: 0, y: 200, width: 300, height: 100))
        myView.titleLbl.text = "Hello from Framework!"
        view.addSubview(myView)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            let vc = FrameworkNavigator.makeSampleViewController()
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
}

