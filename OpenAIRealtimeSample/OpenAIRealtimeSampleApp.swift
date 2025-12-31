//
//  OpenAIRealtimeSampleApp.swift
//  OpenAIRealtimeSample
//
//  Created by Lou Zell on 12/30/25.
//

import SwiftUI

@main
struct OpenAIRealtimeSampleApp: App {
    @State private var contentViewModel = ContentViewModel()
    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: contentViewModel)
        }
    }
}
