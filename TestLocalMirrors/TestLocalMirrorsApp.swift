//
//  TestLocalMirrorsApp.swift
//  TestLocalMirrors
//
//  Created by Nuno on 30/10/2025.
//

import SwiftUI

@main
struct TestLocalMirrorsApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .onAppear {
                    if let url = Bundle.main.url(forResource: "package-list", withExtension: "json"),
                        let data = try? Data(contentsOf: url) {
                        print(String(data: data, encoding: .utf8))
                    }
                }
        }
    }
}
