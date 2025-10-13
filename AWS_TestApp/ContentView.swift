//
//  ContentView.swift
//  AWS_TestApp
//
//  Created by Kyle Dahlstrom on 10/12/25.
//

import SwiftUI
import UIKit

struct ContentView: View {
    @StateObject private var authViewModel = AuthViewModel()
    @State private var window: UIWindow?
    @State private var isSigningIn = false

    var body: some View {
        NavigationView {
            ZStack {
                VStack {
                    if authViewModel.isSignedIn {
                        ClinicalHomeView()
                            .environmentObject(authViewModel)
                    } else {
                        signInView
                    }
                }
                WindowAccessor { win in
                    if let win = win, window == nil {
                        print("[WindowAccessor] UIWindow captured: \(win)")
                        window = win
                    } else if win == nil {
                        print("[WindowAccessor] UIWindow is nil")
                    }
                }
            }
            .onAppear {
                Task {
                    await authViewModel.bootstrap()
                }
            }
            .navigationTitle("AWS Test App")
        }
    }

    private var signInView: some View {
        VStack {
            Text("Please sign in")
                .font(.title)
                .padding()

            Button(action: {
                guard !isSigningIn else {
                    print("[SignIn] Already signing in, ignoring tap.")
                    return
                }
                guard let window = window else {
                    print("[SignIn] No window available for presentation anchor")
                    return
                }
                isSigningIn = true
                print("[SignIn] Starting sign-in with window: \(window)")
                Task {
                    await authViewModel.signIn(presentationAnchor: window)
                    isSigningIn = false
                }
            }) {
                Text(isSigningIn ? "Signing In..." : "Sign In with AWS")
                    .padding()
                    .background(isSigningIn ? Color.gray : Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
            .disabled(isSigningIn)
        }
        .padding()
    }
}

struct ClinicalHomeView: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    var body: some View {
        VStack {
            Text("Welcome to the Clinical Home View")
                .font(.title)
                .padding()

            Text("You are signed in as: \(authViewModel.email)")
                .padding()

            Button(action: {
                Task {
                    await authViewModel.signOut()
                }
            }) {
                Text("Sign Out")
                    .padding()
                    .background(Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
        }
        .padding()
    }
}

struct ReviewListView: View {
    var body: some View {
        Text("Review List View")
            .font(.title)
            .padding()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

// MARK: - WindowAccessor Helper
struct WindowAccessor: UIViewRepresentable {
    var callback: (UIWindow?) -> Void

    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        DispatchQueue.main.async {
            let window = view.window
            self.callback(window)
        }
        return view
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        DispatchQueue.main.async {
            let window = uiView.window
            self.callback(window)
        }
    }
}
