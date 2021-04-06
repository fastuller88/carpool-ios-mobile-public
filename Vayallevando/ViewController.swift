//
//  ViewController.swift
//  Vaya Llevando
//
//
//  Software Propiedad de Vayallevando
//

import UIKit
import WebKit

class ViewController: UIViewController {

    @IBOutlet weak var webView: WKWebView!
    override func viewDidLoad() {
        super.viewDidLoad()
        let url = URL(string: "https://vayallevando.com")
        let URLrequest = URLRequest(url: url!)
        self.webView.load(URLrequest)
    }

   
}

