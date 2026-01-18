//
//  ContentView.swift
//  ToolbarProject
//
//  Created by Miguel Rodriguez on 1/18/26.
//

import SwiftUI

struct ContentView: View {
    @State var isPresenting: Bool = false
    
    var body: some View {
        NavigationStack {
            Text("Intial View")
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) { // .navigationBarLeading is depricating use topBarLeading
                        Button(action: {
                            isPresenting = true
                        }, label: {
                            Image(systemName: "gear")
                        })
                    }
                }
                .sheet(isPresented: $isPresenting) {
                    NavigationStack {
                        Text("Settings Page")
                            .toolbar {
                                ToolbarItem {
                                    Button("Save") {
                                        isPresenting = false // added by Miguel
                                    }
                                }
                            }
                    }
                }
        }
    }
}

#Preview {
    ContentView()
}
