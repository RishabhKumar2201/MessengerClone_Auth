//
//  ContentView.swift
//  MessengerClone
//
//  Created by rentamac on 03/02/2026.
//

import SwiftUI

struct ContentView: View {
    
    @EnvironmentObject var authViewModel: AuthViewModel
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, \(authViewModel.appUser?.firstName ?? "Anonymous")!")
            
            Text("Phone number: \(authViewModel.appUser?.phoneNumber ?? "Not available")")
            
            Button("Sign Out!!!"){
                authViewModel.signOut()
            }.padding()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
