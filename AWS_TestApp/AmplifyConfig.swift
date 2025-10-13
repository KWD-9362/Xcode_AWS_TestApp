//
//  AmplifyConfig.swift
//  AWS_TestApp
//
//  Created by Kyle Dahlstrom on 10/12/25.
//

import Foundation

struct CognitoConfig {
    // Fill these with your Cognito values
    static let region = "us-east-1" // e.g., us-east-1
    static let userPoolId = "us-east-1_S34SQD48h"
    static let appClientId = "178rjeh76lqrb76lr2serkfp5e"
    static let domain = "https://us-east-1s34sqd48h.auth.us-east-1.amazoncognito.com"
    static let signInRedirect = "smartbottle://auth/"
    static let signOutRedirect = "smartbottle://signout/"
}
