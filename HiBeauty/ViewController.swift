//

import UIKit

class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        let vc = TextViewTestViewController()
        vc.modalPresentationStyle = .fullScreen
        present(vc, animated: true)
    }
}

