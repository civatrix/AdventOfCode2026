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
        XCTAssertEqual(day.run(input: input), "5")
    }
    
    func testDay2() throws {
        let input =
"""
#######
#######
#######
#######
#######
#######
#######
"""
        XCTAssertEqual(day.run(input: input), "196")
    }
    
    func testDay3() throws {
        let input =
"""
#...#
.....
.....
.....
#...#
"""
        XCTAssertEqual(day.run(input: input), "1")
    }
    
    func testDay4() throws {
        let input =
"""
.#...
....#
.....
#....
...#.
"""
        XCTAssertEqual(day.run(input: input), "1")
    }
    
    func testDay5() throws {
        let input =
"""
..#....
....#..
.#....#
...#...
#....#.
..#....
....#..
"""
        XCTAssertEqual(day.run(input: input), "6")
    }
}
