//
//  Day4.swift
//  AdventOfCode
//
//  Created by DanielJohns on 2022-11-09.
//

import Foundation

final class Day4: Day {
    func run(input: String) -> String {
        process(input.replacingOccurrences(of: "\n", with: ""))
            .description
    }
    
    private func process(_ input: String) -> Int {
        for endIndex in input.indices {
            var segment = input[input.startIndex...endIndex].map { $0 }
            var startIndex = input.startIndex
            while startIndex < input.endIndex {
                let nextIndex = input.index(startIndex, offsetBy: segment.count, limitedBy: input.endIndex) ?? input.endIndex
                let subsegment = input[startIndex..<nextIndex]
                let matches = zip(segment, subsegment).enumerated().allSatisfy {
                    let (lhs, rhs) = $0.element
                    if lhs == rhs || rhs == "?" {
                        return true
                    } else if lhs == "?" {
                        segment[$0.offset] = rhs
                        return true
                    } else {
                        return false
                    }
                }
                guard matches else {
                    break
                }
                startIndex = nextIndex
            }
            if startIndex == input.endIndex {
                return segment.count
            }
        }
        
        return input.count
    }
}
