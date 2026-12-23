import XCTest
@testable import DevKeeperCore

final class ShellTimeoutTests: XCTestCase {
    func testHungCommandTimesOutAndThrows() async {
        let start = Date()
        do {
            _ = try await ShellExecutor.shared.run(command: "sleep 30", timeout: 1)
            XCTFail("expected timeout")
        } catch {
            XCTAssertTrue(error.localizedDescription.contains("逾時"), error.localizedDescription)
        }
        XCTAssertLessThan(Date().timeIntervalSince(start), 5)
    }

    func testCallerIsReleasedEvenIfAGrandchildHoldsThePipe() async {
        let start = Date()
        // Not the last command, so the shell forks sleep instead of exec'ing it.
        _ = try? await ShellExecutor.shared.run(command: "sleep 8; echo done", timeout: 1)
        XCTAssertLessThan(Date().timeIntervalSince(start), 5)
    }

    func testCallerIsReleasedWhenTheShellExitedButABackgroundChildHoldsThePipe() async {
        let start = Date()
        do {
            _ = try await ShellExecutor.shared.run(command: "sleep 8 & echo hi", timeout: 1)
            XCTFail("expected timeout")
        } catch {}
        XCTAssertLessThan(Date().timeIntervalSince(start), 5)
    }

    #if os(macOS)
    func testFinishedCommandsDoNotKeepDescriptorsOpen() async throws {
        func openDescriptors() throws -> Int { try FileManager.default.contentsOfDirectory(atPath: "/dev/fd").count }
        let before = try openDescriptors()
        for _ in 0..<40 { _ = try await ShellExecutor.shared.run(command: "true") }
        XCTAssertLessThan(try openDescriptors(), before + 20)
    }
    #endif

    func testFastCommandStillReturnsOutput() async throws {
        let out = try await ShellExecutor.shared.run(command: "echo hi", timeout: 5)
        XCTAssertEqual(out.trimmingCharacters(in: .whitespacesAndNewlines), "hi")
    }
}
