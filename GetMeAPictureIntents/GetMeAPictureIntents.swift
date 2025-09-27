//
//  GetMeAPictureIntents.swift
//  GetMeAPictureIntents
//
//  Created by Tobias Fu on 9/25/25.
//

import AppIntents
import ImageLoader

struct GetMeAPictureIntents: AppIntent {
    static var title: LocalizedStringResource { "Get Me Pizza!" }
    static let description: IntentDescription? = IntentDescription("Generate a random image")
    
    @Dependency
    private var loader: Loader
    
//    static let openAppWhenRun: Bool = true
    
    func perform() async throws -> some IntentResult {
        try await loader.load()
        return .result()
    }
}
