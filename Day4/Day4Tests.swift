//
//  Day4Tests.swift
//  AdventOfCodeTests
//
//  Created by DanielJohns on 2022-11-09.
//

import XCTest

final class Day4Tests: XCTestCase {
    let day = Day4()
    
    func testDay() throws {
        let input =
"""
rro??
?g
?g???
??r?????
??g?
??
yy?v?o
???v
b?g??
?y??v?or
????r?o
??
?????
?r??v?r
"""
        XCTAssertEqual(day.run(input: input), "16")
    }
    
    func testDay1() throws {
        let input =
"""
rgbrgbrgbr
"""
        XCTAssertEqual(day.run(input: input), "3")
    }
}
