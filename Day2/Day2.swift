//
//  Day2.swift
//  AdventOfCode
//
//  Created by DanielJohns on 2022-11-09.
//

import Foundation

final class Day2: Day {
    func run(input: String) -> String {
        let counts = input
            .reduce(into: [Character: Int]()) { partialResult, next in
                partialResult[next, default: 0] += 1
            }
        
        let waypoints = "rvbgyo"
            .map { String(repeating: $0, count: counts[$0, default: 0]) }
            .joined()
        var path = "oygbvr".prefix(6)
        var total = 0
        for waypoint in waypoints {
            let index = path.index(after: path.firstIndex(of: waypoint)!)
            total += path.distance(from: path.startIndex, to: index)
            path = path[index...] + path[path.startIndex..<index]
        }
        
        return total.description
    }
}
