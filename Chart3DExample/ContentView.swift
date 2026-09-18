//
//  ContentView.swift
//  Chart3DExample
//
//  Created by Artem Novichkov on 11.06.2025.
//

import SwiftUI
import Charts
import Spatial
import Combine

struct ContentView: View {

    @State private var irisData: [Iris] = []
    @State private var pose = Chart3DPose(azimuth: .degrees(0), inclination: .degrees(20))
    @State private var azimuthAngle: Angle2D = .degrees(0)
    private let timer = Timer.publish(every: 0.03, on: .main, in: .common).autoconnect()

    var body: some View {
        Chart3D(irisData) { iris in
            PointMark(
                x: .value("Petal Length", iris.petalLength),
                y: .value("Petal Width", iris.petalWidth),
                z: .value("Sepal Length", iris.sepalLength)
            )
            .foregroundStyle(by: .value("Species", iris.species))
            .symbol(.cube)
            .symbolSize(0.05)
        }
        .chartXScale(domain: 1...8, range: -1.5...1.5)
        .chartYScale(domain: 0...3, range: -0.5...0.5)
        .chartZScale(domain: 4...8, range: -0.5...0.5)
        .chartXAxisLabel("Petal Length (cm)")
        .chartYAxisLabel("Petal Width (cm)")
        .chartZAxisLabel("Sepal Length (cm)")
        .chart3DCameraProjection(.perspective)
        .chart3DPose($pose)
        .onAppear {
            irisData = parseIrisData()
        }
        .onReceive(timer) { _ in
            azimuthAngle += .degrees(1)
            if azimuthAngle.degrees >= 360 {
                azimuthAngle = .degrees(0)
            }
            pose = Chart3DPose(azimuth: azimuthAngle, inclination: .degrees(20))
        }
    }
}

#Preview {
    ContentView()
}
