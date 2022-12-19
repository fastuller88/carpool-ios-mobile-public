//
// ViewController.swift
// Kombicar
//
//
//  Software Propiedad de Kombicar
//

import UIKit
import WebKit

class ViewController: UIViewController {

    @IBOutlet weak var webView: WKWebView!
    override func viewDidLoad() {
        super.viewDidLoad()
        let url = URL(string: "https://kombicar.com")
        let URLrequest = URLRequest(url: url!)
        self.webView.load(URLrequest)
    }

   
}

