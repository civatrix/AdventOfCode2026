//
//  Day3.swift
//  AdventOfCode
//
//  Created by DanielJohns on 2022-11-09.
//

import Foundation

final class Day3: Day {
    func run(input: String) -> String {
        let grid = input.lines.map { $0.map { $0 } }
        let size = grid.count
        
        var count = 0
        for row in 0..<size {
            for column in 0..<size {
                guard grid[column][row] == "#" else {
                    continue
                }
                let maxLength = min(size - row, size - column)
                for length in 1..<maxLength {
                    if grid[column + length][row] == "#" && grid[column][row + length] == "#" && grid[column + length][row + length] == "#" {
                        count += 1
                    }
                }
            }
        }
        
        return count.description
    }
}
