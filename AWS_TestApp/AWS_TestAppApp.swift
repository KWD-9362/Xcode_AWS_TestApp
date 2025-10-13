//
//  AWS_TestAppApp.swift
//  AWS_TestApp
//
//  Created by Kyle Dahlstrom on 10/12/25.
//

import SwiftUI

@main
struct SmartBottleClinicApp: App {
    @StateObject private var auth = AuthViewModel()

    init() {
        print("Initializing SmartBottleClinicApp")
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .task {
                    print("Bootstrapping AuthViewModel")
                    await auth.bootstrap()
                }
                .environmentObject(auth)
        }
    }
}
