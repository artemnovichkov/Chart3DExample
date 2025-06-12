//
//  Iris.swift
//  Chart3DExample
//
//  Created by Artem Novichkov on 11.06.2025.
//

import Foundation
import TabularData

struct Iris: Identifiable {
    let id: Int
    let sepalLength: Double
    let sepalWidth: Double
    let petalLength: Double
    let petalWidth: Double
    let species: String
}

func parseIrisData() -> [Iris] {
    let fileUrl = Bundle.main.url(forResource: "Iris", withExtension: "csv")!
    let dataFrame = try! DataFrame(contentsOfCSVFile: fileUrl)
    return dataFrame.rows.compactMap { row in
        guard let id = row["Id"] as? Int,
              let sepalLengthCm = row["SepalLengthCm"] as? Double,
              let sepalWidthCm = row["SepalWidthCm"] as? Double,
              let petalLengthCm = row["PetalLengthCm"] as? Double,
              let petalWidthCm = row["PetalWidthCm"] as? Double,
              let species = row["Species"] as? String else {
            return nil
        }
        return Iris(id: id,
                    sepalLength: sepalLengthCm,
                    sepalWidth: sepalWidthCm,
                    petalLength: petalLengthCm,
                    petalWidth: petalWidthCm,
                    species: species)
    }
}
