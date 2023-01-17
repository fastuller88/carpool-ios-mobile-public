import UIKit
import WebKit

class ViewController: UIViewController, WKNavigationDelegate {

    @IBOutlet weak var webView: WKWebView!
    let myNotification = Notification.Name(rawValue:"MyNotification")
    let loginInformation = UserDefaults.standard
    
    var defualtUrl : String = "https://kombicar.com"
    var storedUrl : String = ""
    var useUrl : String = ""
    var token : String = "";
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        UserDefaults.standard.register(defaults: ["UserAgent" : "KombicarIOS/1.0"])
        //Retrieving the fcmToken
        let prefs = UserDefaults.standard
        token = prefs.string(forKey: "token") ?? ""
        print("token from userDefaults " + token )
//        let url = prefs.string(forKey: "url") ?? ""
        

        NotificationCenter.default.addObserver(self, selector: #selector(pushReceiver(_:)), name: NSNotification.Name(rawValue: "pushReceiver"), object: nil)
        
        if loginInformation.object(forKey: "url") != nil
           {
            storedUrl = loginInformation.object(forKey: "url") as! String
               print("Stored url: " + storedUrl )
               if storedUrl.isEmpty
               {
                   useUrl = defualtUrl
               }else {
                   useUrl = storedUrl
               }
            
           }else {
               useUrl = defualtUrl
           }


           print("url using: " + useUrl)

        loginInformation.set(defualtUrl, forKey: "url")
           self.loginInformation.synchronize()
        
        loadUrl(url: useUrl)
        
    }
    
    //When post notification then below method is called.
    @objc func pushReceiver(_ notifi: NSNotification)
    {
//        print("Catch notification -------<")
        let dicNotifi: [AnyHashable : Any] = notifi.userInfo!
//        NSLog("notificiation Info %@ \n", dicNotifi)
        
//        print("Received from noti: \(String(describing: dicNotifi))")
        
        if let url = dicNotifi["url"] {
            loadUrl( url: url as! String )
        }
    }
    
    func loadUrl(url: String) {
        
        if(token == "") {
            print("Not load url cause token is empty")
        }else{
            let urlToLoad = url + "?device=ios&registrationToken="+token
            
            print("Trying to open: \(String(describing: urlToLoad))")
            
            self.webView.load(URLRequest(url: URL(string: urlToLoad)!))
        }

    }

    func loadUrl(url: String, token: String) {
        
        if(token == "") {
            print("Not load url cause token is empty")
        }else{
            let urlToLoad = url + "?device=ios&registrationToken="+token
            
            print("Trying to open: \(String(describing: urlToLoad))")
            
            self.webView.load(URLRequest(url: URL(string: urlToLoad)!))
        }

    }
    
    
}

