//
//  Day2.swift
//  AdventOfCode
//
//  Created by DanielJohns on 2022-11-09.
//

import Foundation

final class Day2: Day {
    func run(input: String) -> String {
        var path = "oygbvr".prefix(6)
        var total = 0
        for waypoint in input {
            let index = path.index(after: path.firstIndex(of: waypoint)!)
            total += path.distance(from: path.startIndex, to: index)
            path = path[index...] + path[path.startIndex..<index]
        }
        
        return total.description
    }
}
