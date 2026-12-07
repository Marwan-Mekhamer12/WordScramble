# WordScramble

A word game built with **SwiftUI**. The app picks a random eight-letter word, and you build as many new words as you can using only its letters.

## How to Play

1. A random root word appears as the screen title (for example, `silkworm`).
2. Type a new word made from the letters of the root word.
3. Press **Return** to submit it.
4. Valid words are added to the top of your list, along with an icon showing the word's length.

## Validation Rules

A submitted word is rejected if it:

- **Was already used**: every word must be original.
- **Can't be spelled from the root word**: each letter can only be used as many times as it appears in the root word.
- **Isn't a real word**: checked with iOS's built-in spell checker.

## Concepts Covered

- `@State` and two-way bindings with `$`
- `List`, `Section`, and `ForEach`
- `TextField` with `.onSubmit`
- `.onAppear` for game setup
- `.alert` for error messages
- Loading a text file from the app bundle (`Bundle.main`)
- `UITextChecker` for spell checking
- String handling: `lowercased()`, `trimmingCharacters`, `components(separatedBy:)`
- Optionals, `guard`, and `??`
- `withAnimation`

Make sure `start.txt` (one word per line) is included in the project and checked under **Target Membership**. Without it, the app will stop with a `fatalError`.

## Possible Improvements

- Reject words shorter than 1 letters
- Reject the root word itself
- Add a scoring system
- Add a "New Game" button
- Save high scores

## Screen Shoots and Video

<img width="236" height="477" alt="Screen Shot 2026-12-07 at 3 39 05 PM" src="https://github.com/user-attachments/assets/fad433ff-b64f-4b7e-ba18-06346bd1c3bb" />
<img width="237" height="479" alt="Screen Shot 2026-12-07 at 3 38 51 PM" src="https://github.com/user-attachments/assets/f9039fde-92ff-4e95-a27f-da384ab202aa" />
<img width="233" height="471" alt="Screen Shot 2026-12-07 at 3 38 37 PM" src="https://github.com/user-attachments/assets/96aec653-77e8-4d98-b798-827a4e788e96" />
<img width="235" height="476" alt="Screen Shot 2026-12-07 at 3 38 25 PM" src="https://github.com/user-attachments/assets/9191a133-deea-43a1-9990-495fb371badc" />
<img width="234" height="481" alt="Screen Shot 2026-12-07 at 3 38 15 PM" src="https://github.com/user-attachments/assets/2afaa285-5c5e-49f2-86e7-22cd6cf505b6" />
<img width="231" height="479" alt="Screen Shot 2026-12-07 at 3 38 01 PM" src="https://github.com/user-attachments/assets/edbc0e03-67bd-4e45-9fe4-abdb8be0d829" />

https://github.com/user-attachments/assets/1dafea70-6248-4bef-85bb-165bd8a02aec

## Author

Created by **Marwan Mekhamer**.
