//
//  ContentView.swift
//  TableSwiftUI3
//
//  Created by Carino, Angelina on 4/8/26.
//

import SwiftUI
import MapKit


let data = [
    Item(name: "Magic Kingdom", neighborhood: " Lake Buena Vista. FL 32830", category: "Florida", desc: "Magic Kingdom at Walt Disney World Resort is a whimsical theme park where fairy tales come to life. As well as enchanting experiences like meeting beloved Disney characters, it’s a place full of magic, adventure, and unforgettable memories for visitors of all ages.", address: "1180 Seven Seas Drive", lat: 28.4177 ,long: -81.5812,  imageName: "Castle"),
    Item(name: "Candytopia", neighborhood: "Suite 2000, Dallas, TX 75231", category: "Dallas", desc: "Candytopia is a colorful, interactive candy wonderland where sweet dreams come to life. Guests can explore imaginative rooms, play fun games, snap vibrant photos, and indulge in endless sugary delights in a playful, immersive experience for all ages.", address: "8021 Walnut Hill Ln.", lat: 32.8813, long: -96.7686, imageName: "Candytopia"),
    Item(name: "Sweet Tooth Hotel", neighborhood: "#100 Dallas, TX 75201", category: "Dallas", desc: "Sweet Tooth Hotel is an immersive art experience and interactive gallery in Dallas where creativity meets candy-inspired fun. Walk through vibrant, thematic installations crafted by local and emerging artists, snap colorful, Instagram‑worthy photos, and cap your visit with craft cocktails in the Calirosa Lounge — a playful blend of art, imagination, and social fun. ", address: "1511 Elm Street", lat: 32.7816, long: -96.7993, imageName: "Sweettoothhotel"),
    Item(name: "Hogwarts", neighborhood: "Orlando, FL 32819", category: "Florida", desc: "Step into the magical world of The Wizarding World of Harry Potter at Universal Studios, where enchanting streets, iconic shops, and a towering castle bring the beloved story to life. From casting spells to sipping butterbeer, every detail immerses you in a truly unforgettable adventure. ", address: "6000 Universal Boulevard", lat: 28.4720, long: -81.4680, imageName: "Hogwarts"),
    Item(name: "Barbie World", neighborhood: "Frisco,TX 75034", category: "Dallas", desc: "World of Barbie is an immersive, interactive exhibition that brings Barbie's World to Life.Vistors could explore a life size Barbie Dreamhouse, sit in her DreamCamper van, try their hand in Barbie Sound Studio, board a Barbie interstellar rocket, and see decades of Barbie dolls and accessories.", address: "2601 Preston Rd.", lat: 33.0990, long: -96.8111, imageName: "Barbie World"),
    Item(name: "Niagara Falls", neighborhood: "Niagara Falls, NY 14303", category: "New York", desc: "Niagara Falls is a breathtaking natur in al wonder on the U.S.–Canada border, just outside Buffalo, New York. Visitors can marvel at the thundering waterfalls, take boat tours like the iconic Maid of the Mist, explore scenic parks and observation decks, and feel the sheer power and beauty of one of the world’s most famous waterfalls.", address: "332 Prospect St", lat: 43.0962, long: -79.0377, imageName: "Falls")
]

struct Item: Identifiable {
    let id = UUID()
    let name: String
    let neighborhood: String
    let category: String
    let desc: String
    let address: String
    let lat: Double
    let long: Double
    let imageName: String
}

struct ContentView: View {
// initialize variables for Map in List View abd set zoom and centering location
@State private var region = MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: 30.295190, longitude: -97.726220), span: MKCoordinateSpan(latitudeDelta: 0.07, longitudeDelta: 0.07))
    
    let categories = ["All"] + Array(Set(data.map { $0.category })).sorted()
       @State private var selectedCategory = "All"

       var filteredData: [Item] {
           if selectedCategory == "All" {
               return data
           } else {
               return data.filter { $0.category == selectedCategory }
           }
       } // end filteredData
    
    
var body: some View {
    NavigationView {
    VStack {
    Picker("Category", selection: $selectedCategory) {
          ForEach(categories, id: \.self) { category in
              Text(category).tag(category)
          }
      } // end Picker
      .pickerStyle(.menu)
      .padding()

        List(filteredData, id: \.name) { item in
            NavigationLink(destination: DetailView(item: item)) {
                HStack {
                    Image(item.imageName)
                        .resizable()
                        .frame(width: 50, height: 50)
                        .cornerRadius(10)
                    VStack(alignment: .leading) {
                        Text(item.name)
                            .font(.headline)
                        Text(item.category)
                            .font(.subheadline)
                        Text(item.neighborhood)
                            .font(.subheadline)
                    } // end internal VStack
                } // end HStack
            } // end NavigationLink
        } // end List
    
// Map code inserted after list
Map(coordinateRegion: $region, annotationItems: data) { item in
MapAnnotation(coordinate: CLLocationCoordinate2D(latitude: item.lat, longitude: item.long)) {
Image(systemName: "mappin.circle.fill")
    .foregroundColor(.red)
    .font(.title)
    .overlay(
Text(item.name)
       .font(.subheadline)
       .foregroundColor(.black)
       .fixedSize(horizontal: true, vertical: false)
       .offset(y: 25)
)
}
} // end Map
.frame(height: 300)
.padding(.bottom, -30)
            
            
        } // end VStack
        .listStyle(PlainListStyle())
             .navigationTitle("Cool Places in America")
         } // end NavigationView
    } // end body
}


struct DetailView: View {
// initialize variables for Map in Detail View abd set zoom and centering on specific item
@State private var region: MKCoordinateRegion
         
init(item: Item) {
self.item = item
_region = State(initialValue: MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: item.lat, longitude: item.long), span: MKCoordinateSpan(latitudeDelta: 0.20, longitudeDelta: 0.20)))
}
        
let item: Item
               
var body: some View {
VStack {
   Image(item.imageName)
       .resizable()
       .aspectRatio(contentMode: .fit)
       .frame(maxWidth: 200)
   Text("Neighborhood: \(item.neighborhood)")
       .font(.subheadline)
   Text("Category: \(item.category)")
       .font(.subheadline)
       
   Text((item.address))
       .font(.subheadline)
       .frame(maxWidth: .infinity, alignment: .leading)
       .padding()
   Text("Description: \(item.desc)")
       .font(.subheadline)
       .padding(10)
               
//Map code in Detail View
Map(coordinateRegion: $region, annotationItems: [item]) { item in
    MapAnnotation(coordinate: CLLocationCoordinate2D(latitude: item.lat, longitude: item.long)) {
    Image(systemName: "mappin.circle.fill")
      .foregroundColor(.red)
      .font(.title)
      .overlay(
    Text(item.name)
      .font(.subheadline)
      .foregroundColor(.black)
      .fixedSize(horizontal: true, vertical: false)
      .offset(y: 25)
    )
    }
} // end Map
    .frame(height: 300)
    .padding(.bottom, -60)
    Spacer()
           
    } // end VStack
    .navigationTitle(item.name)
   
        } // end body
     } // end DetailView
   

#Preview {
    ContentView()
}
           
                    
    
