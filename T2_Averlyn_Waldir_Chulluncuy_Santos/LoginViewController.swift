//
//  LoginViewController.swift
//  T2_Averlyn_Waldir_Chulluncuy_Santos
//
//  Created by Averlyn Waldir Chulluncuy Santos on 02/12/26.
//

import UIKit
import FirebaseCore
import FirebaseAuth

class LoginViewController: UIViewController {

    @IBOutlet weak var logoImageView: UIImageView!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var loginButton: UIButton!
    @IBOutlet weak var registerButton: UIButton!
    @IBOutlet weak var forgotPasswordButton: UIButton!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    private func setupUI() {
        view.backgroundColor = .white

        styleTextField(emailTextField, placeholder: "")
        emailTextField.keyboardType = .emailAddress
        emailTextField.autocapitalizationType = .none
        emailTextField.autocorrectionType = .no

        styleTextField(passwordTextField, placeholder: "")
        passwordTextField.isSecureTextEntry = true
        passwordTextField.autocapitalizationType = .none
        passwordTextField.autocorrectionType = .no

        // Botón rojo Ingresar (#C8102E)
        styleButton(
            loginButton,
            title: "Ingresar",
            backgroundColor: UIColor(red: 200.0 / 255.0, green: 16.0 / 255.0, blue: 46.0 / 255.0, alpha: 1.0)
        )

        // Botón azul Registrar (#007AFF)
        styleButton(
            registerButton,
            title: "Registrar",
            backgroundColor: UIColor(red: 0.0, green: 122.0 / 255.0, blue: 1.0, alpha: 1.0)
        )

        forgotPasswordButton?.setTitle("¿Olvidaste tu contraseña? Aquí", for: .normal)
        forgotPasswordButton?.setTitleColor(UIColor(red: 0.0, green: 122.0 / 255.0, blue: 1.0, alpha: 1.0), for: .normal)

        activityIndicator?.hidesWhenStopped = true
        activityIndicator?.stopAnimating()

        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }

    private func styleTextField(_ textField: UITextField?, placeholder: String) {
        guard let tf = textField else { return }
        tf.placeholder = placeholder
        tf.borderStyle = .none
        tf.backgroundColor = .white
        tf.layer.borderColor = UIColor(white: 0.88, alpha: 1.0).cgColor
        tf.layer.borderWidth = 1.0
        tf.layer.cornerRadius = 6.0
        tf.clipsToBounds = true

        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 44))
        tf.leftView = paddingView
        tf.leftViewMode = .always
    }

    private func styleButton(_ button: UIButton?, title: String, backgroundColor: UIColor) {
        guard let btn = button else { return }
        btn.setTitle(title, for: .normal)
        btn.setTitleColor(.white, for: .normal)
        btn.backgroundColor = backgroundColor
        btn.layer.cornerRadius = 6.0
        btn.clipsToBounds = true
        btn.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }

    private func setLoading(_ isLoading: Bool) {
        loginButton?.isEnabled = !isLoading
        registerButton?.isEnabled = !isLoading
        forgotPasswordButton?.isEnabled = !isLoading
        if isLoading {
            activityIndicator?.startAnimating()
        } else {
            activityIndicator?.stopAnimating()
        }
    }

    // MARK: - Validaciones Locales

    private func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        return NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: email)
    }

    private func validateCredentials(email: String, password: String) -> (isValid: Bool, message: String?) {
        if email.isEmpty && password.isEmpty {
            return (false, "Por favor, ingrese su correo electrónico y contraseña.")
        }
        if email.isEmpty {
            return (false, "El campo de correo electrónico no puede estar vacío.")
        }
        if !isValidEmail(email) {
            return (false, "El formato del correo electrónico no es válido. Ejemplo: usuario@dominio.com")
        }
        if password.isEmpty {
            return (false, "El campo de contraseña no puede estar vacío.")
        }
        if password.count < 6 {
            return (false, "La contraseña debe tener al menos 6 caracteres.")
        }
        return (true, nil)
    }

    private func isFirebaseConfigured() -> Bool {
        if FirebaseApp.app() == nil {
            showAlert(
                title: "Firebase no configurado",
                message: "No se encontró el archivo GoogleService-Info.plist en el proyecto. Agrégalo siguiendo la guía de configuración de Firebase."
            )
            return false
        }
        return true
    }

    private func mapFirebaseAuthError(_ error: Error) -> String {
        let nsError = error as NSError
        guard let code = AuthErrorCode(rawValue: nsError.code) else {
            return error.localizedDescription
        }
        switch code {
        case .invalidEmail:
            return "El formato del correo electrónico no es válido."
        case .wrongPassword, .invalidCredential:
            return "Correo o contraseña incorrectos. Verifica tus credenciales."
        case .userNotFound:
            return "No existe una cuenta registrada con ese correo electrónico."
        case .emailAlreadyInUse:
            return "Este correo electrónico ya se encuentra registrado."
        case .weakPassword:
            return "La contraseña es muy débil. Debe tener al menos 6 caracteres."
        case .userDisabled:
            return "Esta cuenta de usuario ha sido deshabilitada."
        case .tooManyRequests:
            return "Demasiados intentos fallidos. Intenta nuevamente más tarde."
        case .networkError:
            return "Error de conexión a internet. Verifica tu red e intenta de nuevo."
        default:
            return error.localizedDescription
        }
    }

    private func showAlert(title: String, message: String, completion: (() -> Void)? = nil) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Aceptar", style: .default) { _ in
            completion?()
        })
        present(alert, animated: true)
    }

    // MARK: - Acciones IBAction & Firebase Auth

    @IBAction func loginAction(_ sender: UIButton) {
        dismissKeyboard()
        let email = emailTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let password = passwordTextField.text ?? ""

        let validation = validateCredentials(email: email, password: password)
        guard validation.isValid else {
            showAlert(title: "Error de Validación", message: validation.message ?? "Datos inválidos.")
            return
        }

        guard isFirebaseConfigured() else { return }

        setLoading(true)
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] _, error in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.setLoading(false)
                if let error = error {
                    self.showAlert(title: "Error al iniciar sesión", message: self.mapFirebaseAuthError(error))
                } else {
                    self.performSegue(withIdentifier: "goToMatches", sender: self)
                }
            }
        }
    }

    @IBAction func registerAction(_ sender: UIButton) {
        dismissKeyboard()
        let email = emailTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let password = passwordTextField.text ?? ""

        let validation = validateCredentials(email: email, password: password)
        guard validation.isValid else {
            showAlert(title: "Error de Validación", message: validation.message ?? "Datos inválidos.")
            return
        }

        guard isFirebaseConfigured() else { return }

        setLoading(true)
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] _, error in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.setLoading(false)
                if let error = error {
                    self.showAlert(title: "Error de Registro", message: self.mapFirebaseAuthError(error))
                } else {
                    self.showAlert(
                        title: "Registro Exitoso",
                        message: "Tu cuenta ha sido creada correctamente. Bienvenido a NBA App."
                    ) { [weak self] in
                        self?.performSegue(withIdentifier: "goToMatches", sender: self)
                    }
                }
            }
        }
    }

    @IBAction func forgotPasswordAction(_ sender: UIButton) {
        dismissKeyboard()
        let prefilledEmail = emailTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        let alert = UIAlertController(
            title: "Recuperar contraseña",
            message: "Ingresa tu correo electrónico para enviarte el enlace de restablecimiento.",
            preferredStyle: .alert
        )
        alert.addTextField { textField in
            textField.placeholder = "correo@ejemplo.com"
            textField.keyboardType = .emailAddress
            textField.autocapitalizationType = .none
            textField.text = prefilledEmail
        }

        let sendAction = UIAlertAction(title: "Enviar", style: .default) { [weak self] _ in
            guard let self = self else { return }
            let resetEmail = alert.textFields?.first?.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

            if resetEmail.isEmpty {
                self.showAlert(title: "Error de Validación", message: "Debes ingresar un correo electrónico.")
                return
            }
            if !self.isValidEmail(resetEmail) {
                self.showAlert(title: "Error de Validación", message: "El formato del correo electrónico no es válido.")
                return
            }
            guard self.isFirebaseConfigured() else { return }

            self.setLoading(true)
            Auth.auth().sendPasswordReset(withEmail: resetEmail) { [weak self] error in
                DispatchQueue.main.async {
                    guard let self = self else { return }
                    self.setLoading(false)
                    if let error = error {
                        self.showAlert(title: "Error", message: self.mapFirebaseAuthError(error))
                    } else {
                        self.showAlert(
                            title: "Correo enviado",
                            message: "Se ha enviado un enlace de restablecimiento de contraseña a \(resetEmail). Revisa tu bandeja de entrada o spam."
                        )
                    }
                }
            }
        }

        alert.addAction(sendAction)
        alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
        present(alert, animated: true)
    }
}
