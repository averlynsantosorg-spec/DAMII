//
//  SplashViewController.swift
//  T2_Averlyn_Waldir_Chulluncuy_Santos
//
//  Created by Averlyn Waldir Chulluncuy Santos on 02/12/26.
//

import UIKit

class SplashViewController: UIViewController {

    @IBOutlet weak var logoImageView: UIImageView!
    @IBOutlet weak var footerLabel: UILabel!

    private var hasNavigated = false

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        view.isUserInteractionEnabled = false
        footerLabel?.text = "Desarrollado por Averlyn\n2026"
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard !hasNavigated else { return }
        hasNavigated = true

        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) { [weak self] in
            self?.performSegue(withIdentifier: "goToLogin", sender: self)
        }
    }
}
