//
//  ContentViewModel.swift
//  OpenAIRealtimeSample
//
//  Created by Lou Zell on 12/31/25.
//

import SwiftUI

@Observable
final class ContentViewModel {
    private let realtimeManager = RealtimeManager()
    private var realtimeConversationTask: Task<Void, Never>?

    var isRealtimeConversationActive = false {
        didSet {
            self.isRealtimeConversationActive ? self.startConversation() : self.stopConversation()
        }
    }

    private func startConversation() {
        self.realtimeConversationTask = Task {
            do {
                try await self.realtimeManager.startConversation()
            } catch {
                print("Could not start realtime conversation: \(error)")
                Task {
                    self.isRealtimeConversationActive = false
                }
            }
        }
    }

    private func stopConversation() {
        self.realtimeConversationTask?.cancel()
        self.realtimeConversationTask = nil
        Task {
            await self.realtimeManager.stopConversation()
        }
    }
}
