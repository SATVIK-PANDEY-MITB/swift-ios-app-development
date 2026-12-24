# Swift & iOS Projects and Codes

Playground labs, exercises, and UIKit app projects from a two-semester **Swift & iOS App Development** program at **Manipal Institute of Technology, Bengaluru**.

The repository follows the path of the course: Swift fundamentals in Playgrounds first, then small iOS apps built with UIKit and storyboards in Xcode.

**Contents:** [About](#about) · [App projects](#app-projects) · [Course modules](#course-modules) · [Skills and concepts](#skills-and-concepts) · [Getting started](#getting-started) · [Acknowledgements](#acknowledgements) · [Author](#author)

## About

The program was a hands-on introduction to native iOS development, taught through structured lab sessions, coding exercises, and app-building activities. It covered Swift, Swift Playgrounds, Xcode, and SwiftUI, along with user interface design, application workflows, and app architecture.

This repository keeps that coursework in one place, as a record of the learning process and a reference for anyone starting out with Swift. These are learning projects rather than production apps.

| Material | Count | Format |
| --- | --- | --- |
| App projects | 6 | Xcode projects (UIKit + storyboards) |
| Course modules | 3 | 15 Swift Playgrounds and 1 debugging project |

## App projects

Each folder contains its own Xcode project.

| Project | What it does | Concepts |
| --- | --- | --- |
| [Apple_pie](Apple_pie/) | Word-guessing game with an on-screen letter keyboard, a limit of seven incorrect guesses per word, win/loss counts, and a tree image that changes with the guesses remaining. | Separate `Game` struct, computed property, outlet collection, image assets |
| [BMI_calculator](BMI_calculator/) | Calculates BMI from height (cm) and weight (kg) and shows a category such as Underweight or Normal. | Text input, optional binding, `switch` ranges, number formatting |
| [Temp_convertor](Temp_convertor/) | Converts a Celsius value to Fahrenheit. | Outlets, actions, numeric conversion |
| [Login](Login/) | Login-style screen that opens a second screen titled with the username, "Forgot Username", or "Forgot Password". It is a navigation exercise and does not authenticate users. | Navigation controller, `prepare(for:sender:)`, `performSegue` |
| [Segues](Segues/) | Three-screen exercise in presenting screens and returning to an earlier one. | Storyboard segues, unwind segues |
| [Calculator](Calculator/) | Calculator keypad and display layout. This is an interface-building exercise; the arithmetic is not implemented. | Nested stack views, storyboard layout |

## Course modules

The labs are Swift Playgrounds with several exercise pages each. Many of the "App Exercise" pages apply a topic to a fitness-tracking scenario. Some pages contain only the original prompt or starter code.

### [1 - Getting Started 2](1%20-%20Getting%20Started%202/)

| Lab | Type | Topics |
| --- | --- | --- |
| [Introduction to Swift and Playgrounds](1%20-%20Getting%20Started%202/1%20-%20Introduction%20to%20Swift%20and%20Playgrounds/) | Playground | Printing output and using the console |
| [Constants, Variables, and Data Types](1%20-%20Getting%20Started%202/2%20-%20Constants,%20Variables,%20and%20Data%20Types/) | Playground | `let` and `var`, type safety, type inference |
| [Operators](1%20-%20Getting%20Started%202/3%20-%20Operators/) | Playground | Arithmetic, compound assignment, order of operations, numeric conversion |
| [Control Flow](1%20-%20Getting%20Started%202/4%20-%20Control%20Flow/) | Playground | Logical operators, `if`/`else`, `switch`, ternary operator |
| [Debugging](1%20-%20Getting%20Started%202/6%20-%20Debugging/) | Xcode project | `FirstTimeDebugging`, a practice project that still contains errors to find and fix |

### [2 - Introduction to UIKit 2](2%20-%20Introduction%20to%20UIKit%202/)

| Lab | Type | Topics |
| --- | --- | --- |
| [Strings](2%20-%20Introduction%20to%20UIKit%202/1%20-%20Strings/) | Playground | Concatenation, interpolation, comparison, searching |
| [Functions](2%20-%20Introduction%20to%20UIKit%202/2%20-%20Functions/) | Playground | Parameters, argument labels, return values |
| [Structures](2%20-%20Introduction%20to%20UIKit%202/3%20-%20Structures/) | Playground | Instances, default values, memberwise and custom initializers |
| [Classes and Inheritance](2%20-%20Introduction%20to%20UIKit%202/4%20-%20Classes%20and%20Inheritance/) | Playground | Base classes, subclasses, method overriding |
| [Collections](2%20-%20Introduction%20to%20UIKit%202/5%20-%20Collections/) | Playground | Arrays and dictionaries |
| [Loops](2%20-%20Introduction%20to%20UIKit%202/6%20-%20Loops/) | Playground | `for-in`, `while`, `repeat-while` |
| [Guided Project - Apple Pie](2%20-%20Introduction%20to%20UIKit%202/Guided%20Project%20-%20Apple%20Pie/) | Image resources | Tree artwork for the guided project; the app itself is in [Apple_pie](Apple_pie/) |

### [3 - Navigation and Workflows 2](3%20-%20Navigation%20and%20Workflows%202/)

| Lab | Type | Topics |
| --- | --- | --- |
| [Optionals](3%20-%20Navigation%20and%20Workflows%202/1%20-%20Optionals/) | Playground | Optional binding, optional return values, failable initializers |
| [Type Casting](3%20-%20Navigation%20and%20Workflows%202/2%20-%20Type%20Casting/) | Playground | Type inspection, `as?`, collections of `Any` |
| [Guard](3%20-%20Navigation%20and%20Workflows%202/3%20-%20Guard/) | Playground | Early exit, input validation |
| [Scope](3%20-%20Navigation%20and%20Workflows%202/4%20-%20Scope/) | Playground | Local and global scope, variable shadowing |
| [Enumerations](3%20-%20Navigation%20and%20Workflows%202/5%20-%20Enumerations/) | Playground | Enum cases, `switch` matching, enums inside structs |

## Skills and concepts

**Demonstrated in this repository**

- **Swift:** data types, control flow, functions, collections, optionals, structs, classes, inheritance, enumerations, and type casting
- **UIKit:** view controllers, text fields, buttons, labels, image views, and stack views
- **Interface Builder:** storyboard layouts connected to code through outlets and actions
- **Navigation:** navigation controllers, presentation and show segues, unwind segues, and preparing a destination screen
- **App structure:** keeping calculation or game logic in its own struct in `BMI_calculator` and `Apple_pie`

**Also studied during the program**

- **SwiftUI:** part of the wider coursework. The apps in this repository use UIKit.

## Getting started

Xcode and iOS Simulator require **macOS**. On other platforms you can still read the source on GitHub or in any editor.

### Clone the repository

```bash
git clone https://github.com/SATVIK-PANDEY-MITB/Swift_iOS_Projects_and_Codes.git
cd Swift_iOS_Projects_and_Codes
```

### Run an app project

1. Open the project's `.xcodeproj` file in Xcode, for example:

   ```bash
   open Apple_pie/Apple_pie.xcodeproj
   ```

2. Choose an iPhone or iPad simulator, or a connected device, from the run destination menu.
3. Press **Run** (`⌘R`).

The deployment targets are iOS 17.5 for `Calculator` and `Login`, and iOS 18.2 for the other four apps, so you need an Xcode version and simulator that support them. To run on a physical device, select your own team under **Signing & Capabilities**.

`FirstTimeDebugging` is meant to be debugged, so it will not build until its errors are fixed.

### Open a Playground

1. Open a `.playground` file in Xcode, for example:

   ```bash
   open "1 - Getting Started 2/3 - Operators/Lab - Operators.playground"
   ```

2. Pick an exercise page in the Project navigator.
3. Run the page and view its output in the debug area.

### Run a single page in Terminal

Playground pages that use only the Swift standard library or Foundation are plain Swift files, so they can be passed to the `swift` command:

```bash
swift "1 - Getting Started 2/3 - Operators/Lab - Operators.playground/Pages/1. Exercise - Basic Arithmetic.xcplaygroundpage/Contents.swift"
```

This does not work for the UIKit apps or for pages that import UIKit, such as those in the Guard lab. Open those in Xcode.

## Acknowledgements

Sincere thanks to the faculty whose mentorship and support shaped this learning experience:

- [Dr. Shilpa Ankalaki](https://www.linkedin.com/in/dr-shilpa-ankalaki-70843612a/)
- [Dr. Gauri Kalnoor](https://www.linkedin.com/in/dr-gauri-kalnoor-00b41022/)
- [Dr. Gururaj H L](https://www.linkedin.com/in/dr-gururaj-h-l-92513539/)
- The faculty at Manipal Institute of Technology, Bengaluru

The Playground labs are based on exercise material copyrighted by Apple Inc. The applicable terms are in the `License.txt` file inside each Playground's `Resources` folder.

## Author

**Satvik Pandey** · [@SATVIK-PANDEY-MITB](https://github.com/SATVIK-PANDEY-MITB)
