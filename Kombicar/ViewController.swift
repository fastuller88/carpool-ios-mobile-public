import UIKit
import WebKit

class ViewController: UIViewController, WKNavigationDelegate {

    @IBOutlet weak var webView: WKWebView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
//        let url = URL(string: "https://kombicar.com")
//        let URLrequest = URLRequest(url: url!)
//        self.webView.load(URLrequest)
        
        UserDefaults.standard.register(defaults: ["UserAgent" : "KombicarIOS/1.0"])
        //Retrieving the fcmToken
        let prefs = UserDefaults.standard
        let token = prefs.string(forKey: "token") ?? ""
        let url = prefs.string(forKey: "url") ?? ""
        
    
        print("Valdra???: \(String(describing: token))")
        print("Valdra???: \(String(describing: url))")
        
        
        
//        print("URL", URL.valueOf("name")!)
        

        self.webView.load(URLRequest(url: URL(string: "https://kombicar.com?device=ios&registrationToken="+token)!))
        
        

        
    }
    
    
    
    
    
}

