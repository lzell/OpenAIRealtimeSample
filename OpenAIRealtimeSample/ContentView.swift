//
//  ContentView.swift
//  OpenAIRealtimeSample
//
//  Created by Lou Zell on 12/30/25.
//

import SwiftUI

struct ContentView: View {
    let viewModel: ContentViewModel

    var body: some View {
        Button {
            viewModel.isRealtimeConversationActive.toggle()
        } label: {
            Label(
                (viewModel.isRealtimeConversationActive ? "Stop" : "Start") + " realtime session",
                systemImage: viewModel.isRealtimeConversationActive ? "stop.circle" : "play.circle"
            )
        }
        .padding()
        .background(.blue.opacity(0.3))
    }
}
