import SwiftUI
import MapKit

struct ContentView: View {
    
    let itecCampus = CLLocationCoordinate2D(
        latitude: 25.901747,
        longitude: -97.497482
    )
    
    let mainCampus = CLLocationCoordinate2D(
        latitude: 25.898495,
        longitude: -97.492075
    )
    
    let lighthouse = CLLocationCoordinate2D(
        latitude: 26.077984,
        longitude: -97.207133
    )
    
    let spaceX = CLLocationCoordinate2D(
        latitude: 25.9961684,
        longitude: -97.1536817
    )
    
    let southPadre = CLLocationCoordinate2D(
        latitude: 26.111944,
        longitude: -97.169724
    )
    
    let gladysPorterZoo = CLLocationCoordinate2D(
        latitude: 25.9133667,
        longitude: -97.4953825
    )
    
    let downtownBrownsville = CLLocationCoordinate2D(
        latitude: 25.901747,
        longitude: -97.497482
    )
    
    @State var camera: MapCameraPosition = .automatic
    
    var body: some View {
        Map(position: $camera) {
            
            Marker("ITEC Campus",
                   systemImage: "building.2",
                   coordinate: itecCampus)
                .tint(.blue)
            
            Marker("Main Campus",
                   systemImage: "graduationcap",
                   coordinate: mainCampus)
                .tint(.green)
            
            Marker("Port Isabel Lighthouse",
                   systemImage: "mappin.circle",
                   coordinate: lighthouse)
                .tint(.yellow)
            
            Marker("SpaceX Starbase",
                   systemImage: "rocket",
                   coordinate: spaceX)
                .tint(.red)
            
            Marker("South Padre Island",
                   systemImage: "sun.max",
                   coordinate: southPadre)
                .tint(.cyan)
            
            Marker("Gladys Porter Zoo",
                   systemImage: "pawprint",
                   coordinate: gladysPorterZoo)
                .tint(.purple)
            
            Marker("Downtown Brownsville",
                   systemImage: "building.columns",
                   coordinate: downtownBrownsville)
                .tint(.orange)
        }
        .safeAreaInset(edge: .bottom) {
            HStack {
                Spacer()
                
                Button {
                    camera = .region(
                        MKCoordinateRegion(
                            center: itecCampus,
                            latitudinalMeters: 2000,
                            longitudinalMeters: 2000
                        )
                    )
                } label: {
                    Text("ITEC")
                }
                
                Button {
                    camera = .region(
                        MKCoordinateRegion(
                            center: mainCampus,
                            latitudinalMeters: 2000,
                            longitudinalMeters: 2000
                        )
                    )
                } label: {
                    Text("Main")
                }
                
                Button {
                    camera = .region(
                        MKCoordinateRegion(
                            center: lighthouse,
                            latitudinalMeters: 2000,
                            longitudinalMeters: 2000
                        )
                    )
                } label: {
                    Text("Lighthouse")
                }
                
                Button {
                    camera = .region(
                        MKCoordinateRegion(
                            center: spaceX,
                            latitudinalMeters: 4000,
                            longitudinalMeters: 4000
                        )
                    )
                } label: {
                    Text("SpaceX")
                }
                
                Spacer()
            }
            .padding(.top)
            .background(.thinMaterial)
        }
        .mapStyle(.imagery)
    }
}

#Preview {
    ContentView()
}
