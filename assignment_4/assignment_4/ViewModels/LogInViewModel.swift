//
//  LogIn.swift
//  assignment_4
//
//  Created by Troy David on 4/7/26.
//

import Foundation
import FirebaseAuth

class LogInViewModel : ObservableObject {
    @Published var logInError : Error? = nil
    @Published var logOutError : Error? = nil
    @Published var currentUser : User? = nil
    
    
    init() {
        Auth.auth().addStateDidChangeListener() { auth, user in
            self.currentUser = Auth.auth().currentUser
        }
    }
    
    func logIn(email: String, password: String) {
        if !email.isEmpty && !password.isEmpty {
            Auth.auth().signIn(withEmail: email, password: password) { result, error in
                self.logInError = error
            }
        }
    }
    
    func register(email: String, password: String) {
        if !email.isEmpty && !password.isEmpty {
            Auth.auth().createUser(withEmail: email, password: password) { result, error in
                self.logInError = error
            }
        }
    }
    
    func listCurrentUser() -> String {
        if currentUser != nil {
            return currentUser!.email!
        }else{
            return "not logged in"
        }
    }
    
    func logOut() {
        do {
            try(Auth.auth().signOut())
        } catch {
            logOutError = error
        }
    }
    
    func getLogInErrorText() -> String {
        return logInError == nil ? "" : logInError!.localizedDescription
    }
    
    func getLogOutErrorText() -> String {
        return logOutError == nil ? "" : logOutError!.localizedDescription
    }
}
