import SwiftUI
import UIKit

struct Rec: Identifiable { let id = UUID(); let nom: String; let icone: String; let minutes: Int }
let recettes = [
  Rec(nom: "Poulet rôti", icone: "flame", minutes: 60),
  Rec(nom: "Frites Air Fryer", icone: "wind", minutes: 18),
  Rec(nom: "Gratin dauphinois", icone: "oven", minutes: 45),
  Rec(nom: "Riz micro-ondes", icone: "timer", minutes: 12),
]

@main
struct TestApp: App {
  var body: some Scene { WindowGroup { Accueil() } }
}

struct Accueil: View {
  @State private var recherche = ""
  var body: some View {
    NavigationView {
      List {
        Section("Test SwiftUI") {
          Label("Si tu lis ceci, SwiftUI s'affiche", systemImage: "checkmark.seal.fill")
            .foregroundColor(.green).font(.title3.bold())
          TextField("Rechercher une recette", text: $recherche)
        }
        Section("Recettes") {
          ForEach(recettes.filter { recherche.isEmpty || $0.nom.localizedCaseInsensitiveContains(recherche) }) { r in
            NavigationLink(destination: Detail(r: r)) {
              Label("\(r.nom) · \(r.minutes) min", systemImage: r.icone)
            }
          }
        }
      }
      .navigationTitle("Assistant cuisine")
      Detail(r: recettes[0])
    }
  }
}

struct Detail: View {
  let r: Rec
  @State private var restant = 0
  @State private var actif = false
  @State private var fiche = false
  @State private var son = true
  let tic = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
  var body: some View {
    ScrollView {
      VStack(spacing: 20) {
        ZStack {
          LinearGradient(colors: [.orange, .red], startPoint: .topLeading, endPoint: .bottomTrailing)
            .frame(height: 180).cornerRadius(20).shadow(radius: 8)
          Image(systemName: r.icone).font(.system(size: 80)).foregroundColor(.white)
        }
        Text(r.nom).font(.largeTitle.bold())
        Text(String(format: "%02d:%02d", restant / 60, restant % 60))
          .font(.system(size: 64, weight: .semibold, design: .monospaced))
          .padding().frame(maxWidth: .infinity)
          .background(.ultraThinMaterial).cornerRadius(16)
        ProgressView(value: Double(r.minutes * 60 - restant), total: Double(r.minutes * 60))
        HStack {
          Button(actif ? "Pause" : "Démarrer") {
            if restant == 0 { restant = r.minutes * 60 }
            actif.toggle()
          }.buttonStyle(.borderedProminent)
          Button("Remettre à zéro") { actif = false; restant = 0 }.buttonStyle(.bordered)
        }
        Toggle("Son de fin", isOn: $son)
        Button("Ouvrir une fiche") { fiche = true }
        AsyncImage(url: URL(string: "https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Good_Food_Display_-_NCI_Visuals_Online.jpg/640px-Good_Food_Display_-_NCI_Visuals_Online.jpg")) { img in
          img.resizable().scaledToFit().cornerRadius(12)
        } placeholder: { ProgressView("Image réseau…") }
        .frame(maxHeight: 260)
      }.padding()
    }
    .navigationTitle(r.nom)
    .onReceive(tic) { _ in if actif && restant > 0 { restant -= 1 } }
    .onAppear { UIApplication.shared.isIdleTimerDisabled = true }
    .sheet(isPresented: $fiche) {
      VStack(spacing: 16) {
        Text("Fiche de test").font(.title.bold())
        Text("Feuille modale SwiftUI OK")
        Button("Fermer") { fiche = false }.buttonStyle(.borderedProminent)
      }.padding()
    }
  }
}
