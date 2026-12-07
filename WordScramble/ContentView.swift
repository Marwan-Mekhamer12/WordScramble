//
//  ContentView.swift
//  WordScramble
//
//  Created by Marwan Mekhamer on 04/12/2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var usedWord = [String]()
    @State private var rootWord = ""
    @State private var newWord = ""
    
    @State private var errorTitle = ""
    @State private var errorMessage = ""
    @State private var showError = false
    
    var body: some View {
        
        NavigationStack {
            List {
                Section {
                    TextField("Enter your word", text: $newWord)
                        .textInputAutocapitalization(.never)
                }
                
                Section{
                    ForEach(usedWord, id: \.self){ word in
                        HStack{
                            Image(systemName: "\(word.count).circle")
                            Text(word)
                        }
                    }
                }
            }
            .navigationTitle(rootWord)
            .onSubmit(addNewWord)
            .onAppear(perform: startGame)
            .alert(errorTitle, isPresented: $showError) {
            } message: {
                Text(errorMessage)
            }
        }
    }
    
    func addNewWord() {
        // lowercased() -> بتحول الكلمه ل حروف
        let answer = newWord.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        guard answer.count > 0 else {return}
        
        // More Validitions
        guard isOriginal(answer) else {
            errorWord("Word used Already!", "Be more original.")
            return
        }
        
        guard isPossible(answer) else {
            errorWord("Word not possible", "You can't spell that word from \(rootWord)!")
            return
        }
        
        guard isReal(answer) else {
            errorWord("Word not recognized", "You can't just make them up, you know!")
            return
        }
        
        withAnimation {
            usedWord.insert(answer, at: 0)
        }
        newWord = ""
    }
    
    func startGame() {
        // 1. Find the URL for start.txt in our app bundle
        if let startWordURL = Bundle.main.url(forResource: "start", withExtension: "txt") {
            // 2. Load start.txt into a string
            if let startWord = try? String(contentsOf: startWordURL) {
                // 3. Split the string up into an array of strings, splitting on line breaks
                let allWord = startWord.components(separatedBy: "\n")
                // 4. Pick one random word, or use "silkworm" as a sensible default
                rootWord = allWord.randomElement() ?? "silkworm"
                return
            }
        }
        
        fatalError("Could not load start.txt from bundle.")
    }
    
    func isOriginal(_ word: String) -> Bool {
        !usedWord.contains(word)
    }
    
    func isPossible(_ word: String) -> Bool {
        var tempWord = rootWord
        for letter in word {
            if let pos = tempWord.firstIndex(of: letter){
                tempWord.remove(at: pos)  // we remove it 'cause not used twice
            } else {
                return false
            }
        }
        return true
    }
    
    func isReal(_ word: String) -> Bool {
        let checker = UITextChecker()
        let range = NSRange(location: 0, length: word.utf16.count)
        let misspelledRange = checker.rangeOfMisspelledWord(in: word, range: range, startingAt: 0, wrap: false, language: "en")
        return misspelledRange.location == NSNotFound
    }
    
    func errorWord(_ title: String,_ message: String) {
        errorTitle = title
        errorMessage = message
        showError = true
    }
    
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
