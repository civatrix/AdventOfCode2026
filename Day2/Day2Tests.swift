//
//  Day2Tests.swift
//  AdventOfCodeTests
//
//  Created by DanielJohns on 2022-11-09.
//

import XCTest

final class Day2Tests: XCTestCase {
    let day = Day2()
    
    func testDay() throws {
        let input =
"""
obbvb
"""
        XCTAssertEqual(day.run(input: input), "16")
    }
    
    func testDay2() throws {
        let input =
"""
roygbv
"""
        XCTAssertEqual(day.run(input: input), "11")
    }
    
    func testDay3() throws {
        let input =
"""
vbgyor
"""
        XCTAssertEqual(day.run(input: input), "30")
    }
    
    func testDay4() throws {
        let input =
"""
vvvvvv
"""
        XCTAssertEqual(day.run(input: input), "35")
    }
}
