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
rybryb
"""
        XCTAssertEqual(day.run(input: input), "32")
    }
    
    func testDay2() throws {
        let input =
"""
vrvbvg
"""
        XCTAssertEqual(day.run(input: input), "33")
    }
    
    func testDay3() throws {
        let input =
"""
groovyyoyo
"""
        XCTAssertEqual(day.run(input: input), "55")
    }
    
    func testDay4() throws {
        let input =
"""
roygbvroygbvroygbv
"""
        XCTAssertEqual(day.run(input: input), "103")
    }
}
