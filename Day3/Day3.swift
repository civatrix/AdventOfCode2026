//
//  Day3.swift
//  AdventOfCode
//
//  Created by DanielJohns on 2022-11-09.
//

import Foundation

final class Day3: Day {
    func run(input: String) -> String {
        let grid = input.parseGrid()
        let size = grid.max()!.y
        
        var count = 0
        for y in 0..<size {
            for x in 0..<size {
                guard grid.contains([x, y]) else {
                    continue
                }
                let maxXOffset = size - x
                let maxYOffset = size - y
                for xOffset in 1 ... maxXOffset {
                    for yOffset in 0 ... maxYOffset {
                        if grid.contains([x + xOffset, y + yOffset]) && grid.contains([x - yOffset, y + xOffset]) && grid.contains([x + xOffset - yOffset, y + xOffset + yOffset]) {
                            count += 1
                        }
                    }
                }
            }
        }
        
        return count.description
    }
}
