//
//  ContentView.swift
//  assignment_4
//
//  Created by Troy David on 4/7/26.
//

import SwiftUI


struct ContentView: View {
    
    var body: some View {
        VStack {
            LogOutView()
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(LogInViewModel())
}
