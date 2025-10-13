//
//  AmplifyBootstrap.swift
//  AWS_TestApp
//
//  Created by Kyle Dahlstrom on 10/12/25.
//

import Amplify
import AWSCognitoAuthPlugin
import Foundation

enum AmplifyBootstrap {
    private static var didConfigure = false

    static func configure() throws {
        if didConfigure { return }
        didConfigure = true

        let plugin = AWSCognitoAuthPlugin()
        do {
            try Amplify.add(plugin: plugin)
            try Amplify.configure()
            print("Amplify configured successfully")
        } catch {
            print("Error during Amplify configuration:", error)
            throw error
        }
    }
}
