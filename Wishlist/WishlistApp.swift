//
//  WishlistApp.swift
//  Wishlist
//
//  Created by Dharti Savaliya on 10/16/25.
//
//1. import swiftdata
//2. create model container inside window group

import SwiftUI
import SwiftData


@main
struct WishlistApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Wish.self)
        }
    }
}
