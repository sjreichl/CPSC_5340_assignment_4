//
//  LogInView.swift
//  assignment_4
//
//  Created by Troy David on 4/7/26.
//

import SwiftUI

struct LogInView: View {
    
    @EnvironmentObject var logInVM: LogInViewModel
    @Environment(\.dismiss) var dismiss
    
    @State var email : String = ""
    @State var password : String = ""
    
    var body: some View {
        VStack {
            TextField("email address", text: $email)
                .textInputAutocapitalization(.never)
                .disableAutocorrection(true)
                .border(.secondary)
            
            Text("")
            TextField("password", text: $password)
                .textInputAutocapitalization(.never)
                .disableAutocorrection(true)
                .border(.secondary)
            Text("\n")
            Button {
                logInVM.logIn(email: email, password: password)
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    if logInVM.currentUser != nil {
                        dismiss()
                    }
                }
            } label: {
                Text("Log In")
            }
            Text("\n")
            Button {
                logInVM.register(email: email, password: password)
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    if logInVM.currentUser != nil {
                        dismiss()
                    }
                }
            } label: {
                Text("Register")
            }
            Text("\n")
            Text(logInVM.getLogInErrorText())
        }
        .padding()
    }
}

#Preview {
    LogInView()
        .environmentObject(LogInViewModel())
}

