//
//  assignment_4App.swift
//  assignment_4
//
//  Created by Troy David on 4/7/26.
//

import SwiftUI
import FirebaseCore

class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()
    return true
  }
}

@main
struct assignment_4App: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
    @StateObject private var logInVM = LogInViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(logInVM)
        }
    }
}
