//
//  LogOutView.swift
//  assignment_4
//
//  Created by Troy David on 4/7/26.
//

import SwiftUI

struct LogOutView: View {
    
    @EnvironmentObject var logInVM: LogInViewModel
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("Current User:")
                Text(logInVM.listCurrentUser())
                Text("\n")
                NavigationLink("LogIn") {
                    LogInView()
                }
                Text("\n")
                Button(action: logInVM.logOut) {
                    Text("LogOut")
                }
                Text("\n")
                Text(logInVM.getLogOutErrorText())
            }
        }
    }
}

#Preview {
    LogOutView()
        .environmentObject(LogInViewModel())
}
