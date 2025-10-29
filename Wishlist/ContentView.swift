//
//  ContentView.swift
//  Wishlist
//
//  Created by Dharti Savaliya on 10/16/25.
//
//3. enter swiftdata in contentview file
import SwiftUI
import SwiftData

struct ContentView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Query private var wishes: [Wish] // it will automatically updated when there is some change like update delete in wish mode
    @State private var isAlertShowing: Bool  = false
    @State private var title = ""
    var body: some View {
        
        NavigationStack {
            List {
                ForEach(wishes) { wish in
                    Text(wish.title)
                        .font(.title2.weight(.light))
                        .padding(.vertical, 2)
                    // for delete the wish
                        .swipeActions {
                            Button("Delete", role: .destructive) {
                                modelContext.delete(wish)
                            }
                    }
                }
            } // List
            .navigationTitle("Wishlist")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isAlertShowing.toggle()
                    } label: {
                        Image(systemName: "plus")
                            .imageScale(.large)
                    }
                }
                if wishes.isEmpty != true {
                    ToolbarItem(placement: .bottomBar) {
                        Text("\(wishes.count) Wish\(wishes.count > 1 ? "es" : "")")
                            .fixedSize(horizontal: true, vertical: false)
                    }
                }

            }.alert("Create a new wish", isPresented: $isAlertShowing) {
                TextField("Enter a wish", text: $title)
                Button {
                    modelContext.insert(Wish(title: title)) // save new inserted data
                    title = "" // empty the textfield
                } label: {
                    Text("Save")
                }
            }
            .overlay {
                if wishes.isEmpty {
                    ContentUnavailableView("My Wishlist", systemImage: "heart.circle", description: Text("No Wishes yet.Add one to get started."))
                }
            }
        }
    }
}

#Preview("List with sample Data") {
    
    let container = try! ModelContainer(for: Wish.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    container.mainContext.insert(Wish(title: "Master SwiftData"))
    container.mainContext.insert(Wish(title: "Buy a new iPhone"))
    container.mainContext.insert(Wish(title: "Go to the Gym"))
    container.mainContext.insert(Wish(title: "Travel to Kedarnath"))
   
    
    return ContentView()
        .modelContainer(container)
}

#Preview("Empty List") { // need to connect to swiftData
    ContentView()
        .modelContainer(for: Wish.self, inMemory: true)
}
