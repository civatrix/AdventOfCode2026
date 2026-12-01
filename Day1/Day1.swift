//
//  Day1.swift
//  AdventOfCode
//
//  Created by DanielJohns on 2022-11-09.
//

import Foundation

final class Day1: Day {
    func run(input: String) -> String {
        input.lines
            .reduce(into: [String:Int]()) { partialResult, next in
                partialResult[next, default: 0] += 1
            }
            .sorted {
                $0.value < $1.value
            }
            .prefix(3)
            .map { Int($0.key)! }
            .reduce(1, *)
            .description
    }
}
