//
//  Day3Tests.swift
//  AdventOfCodeTests
//
//  Created by DanielJohns on 2022-11-09.
//

import XCTest

final class Day3Tests: XCTestCase {
    let day = Day3()
    
    func testDay() throws {
        let input =
"""
#.###
.##.#
##.##
.#.#.
.##.#
"""
        XCTAssertEqual(day.run(input: input), "1")
    }
    
    func testDay2() throws {
        let input =
"""
#####
#####
#####
#####
#####
"""
        XCTAssertEqual(day.run(input: input), "30")
    }
}
