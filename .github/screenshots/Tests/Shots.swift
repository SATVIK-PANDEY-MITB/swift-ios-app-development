import XCTest

/// Opens each app, uses it the way a person would, and saves what is on screen.
final class Shots: XCTestCase {
    override func setUp() { continueAfterFailure = false }

    private func open(_ id: String) -> XCUIApplication {
        let app = XCUIApplication(bundleIdentifier: "com.example." + id)
        app.launch()
        XCTAssertTrue(app.wait(for: .runningForeground, timeout: 30))
        sleep(2)
        return app
    }

    private func save(_ name: String) throws {
        sleep(1)
        let folder = URL(fileURLWithPath: ProcessInfo.processInfo.environment["OUT"]!)
        try XCUIScreen.main.screenshot().pngRepresentation.write(to: folder.appendingPathComponent(name + ".png"))
    }

    private func type(_ text: String, in field: XCUIElement) {
        XCTAssertTrue(field.waitForExistence(timeout: 10))
        field.tap()
        sleep(1)
        field.typeText(text)
    }

    func testApplePie() throws {
        let app = open("Apple-pie")
        try save("apple-pie-start")
        for letter in ["E", "A", "T", "C", "S"] { app.buttons[letter].tap() } // the first word is "buccaneer"
        try save("apple-pie-game")
    }

    func testBMI() throws {
        let app = open("BMI-calculator")
        type("170", in: app.textFields.element(boundBy: 0))
        type("65", in: app.textFields.element(boundBy: 1))
        app.buttons["Calculate BMI"].tap()
        try save("bmi-result")
    }

    func testTemperature() throws {
        let app = open("Temp-convertor")
        type("25", in: app.textFields.element(boundBy: 0))
        app.buttons["Convert"].tap()
        try save("temperature-result")
    }

    func testLogin() throws {
        let app = open("Login")
        try save("login-start")
        type("student", in: app.textFields["Username"])
        app.buttons["Log In"].tap()
        try save("login-next")
    }

    func testSegues() throws {
        let app = open("Segues")
        try save("segues-1")
        for screen in 2...3 {
            let button = app.buttons.matching(identifier: "Button").allElementsBoundByIndex.last { $0.isHittable }
            try XCTUnwrap(button).tap()
            try save("segues-\(screen)")
        }
    }

    func testCalculator() throws {
        _ = open("Calculator-2")
        try save("calculator")
    }
}
