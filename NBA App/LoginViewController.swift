//
//  LoginViewController.swift
//  NBA App
//
//  Created by XCODE on 1/12/26.
//

import UIKit

class LoginViewController: UIViewController {
    
    override func viewDidLoad() {
         super.viewDidLoad()

         txtContrasena.isSecureTextEntry = true
     }

     @IBAction func btnIngresar(_ sender: UIButton) {

         let correo = txtCorreo.text ?? ""
         let contrasena = txtContrasena.text ?? ""

         if correo == "usuario@gmail.com" &&
            contrasena == "123456" {

             performSegue(withIdentifier: "irInicio", sender: self)

         } else {

             let alerta = UIAlertController(
                 title: "Error",
                 message: "Correo o contraseña incorrectos",
                 preferredStyle: .alert
             )

             alerta.addAction(UIAlertAction(
                 title: "Aceptar",
                 style: .default
             ))

             present(alerta, animated: true)
         }
     }
    
}

