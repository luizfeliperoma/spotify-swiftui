//
//  ContentView.swift
//  Spotify-SwiftUI
//
//  Created by Turma02 on 07/07/25.
//

import SwiftUI

struct Song: Identifiable {
    var id: Int
    var nome: String
    var artista: String
    var capa: String
}

struct ContentView: View {
    
    
    var arrayMusicas = [
        Song(id: 1, nome: "Mística Sublime", artista: "Colo de Deus", capa: "https://cdns-images.dzcdn.net/images/cover/6cfde45cb3cfef5c1bc31e5816a4b61a/500x500.jpg"),
        Song(id: 2, nome: "Desperta", artista: "Colo de Deus", capa: "https://cdns-images.dzcdn.net/images/cover/8958f310e9a502aefa8ba068785adac2/500x500.jpg"),
        Song(id: 3, nome: "Tu És o Centro", artista: "Adoração e Vida", capa: "https://cdns-images.dzcdn.net/images/cover/6a47136533434f96d7a5fa07c5a2d86a/500x500.jpg"),
        Song(id: 4, nome: "O Céu se Abre", artista: "Amor e Adoração", capa: "https://cdns-images.dzcdn.net/images/cover/b50e65cecf7bdf17ec278989ba947e18/500x500.jpg"),
        Song(id: 5, nome: "Em Tua Presença", artista: "Missionário Shalom", capa: "https://cdns-images.dzcdn.net/images/cover/bc3d77cb688ebc3f4a0b1f1ae65ee081/500x500.jpg"),
        Song(id: 6, nome: "Tua Graça Me Basta", artista: "Davidson Silva", capa: "https://cdns-images.dzcdn.net/images/cover/43de6b6e9bcf19abdb0a05c32f70f2d3/500x500.jpg"),
        Song(id: 7, nome: "Não Há o Que Temer", artista: "Ana Gabriela", capa: "https://cdns-images.dzcdn.net/images/cover/5b1557ec65ee19a53d4e3d32e658d3ae/500x500.jpg"),
        Song(id: 8, nome: "Incendeia Minha Alma", artista: "Eliana Ribeiro", capa: "https://cdns-images.dzcdn.net/images/cover/c25cd61d88212cfbc2f0b90d6a11eecd/500x500.jpg"),
        Song(id: 9, nome: "Ele Me Chama", artista: "Banda Dom", capa: "https://cdns-images.dzcdn.net/images/cover/f6a70a6d0e0e2cb6ae6f64dbcf259944/500x500.jpg"),
        Song(id: 10, nome: "A Vitória do Amor", artista: "Vida Reluz", capa: "https://cdns-images.dzcdn.net/images/cover/5e057fcecf68ed54f93910a7b51fbd03/500x500.jpg"),
        Song(id: 11, nome: "Nova Criatura", artista: "Adriana Arydes", capa: "https://cdns-images.dzcdn.net/images/cover/7a4e5f75c245cdb13b4c408e44eaf681/500x500.jpg"),
        Song(id: 12, nome: "Eu Navegarei", artista: "Comunidade Recado", capa: "https://cdns-images.dzcdn.net/images/cover/185b4be368edc0a3de89dfb39e97c3b1/500x500.jpg"),
        Song(id: 13, nome: "Te Louvarei", artista: "Dunga", capa: "https://cdns-images.dzcdn.net/images/cover/5e547cfbd8b779be18e41cc77f45e7ea/500x500.jpg"),
        Song(id: 14, nome: "Corações ao Alto", artista: "Cosme", capa: "https://cdns-images.dzcdn.net/images/cover/10f132e385bd1e1f02c64a06bd72c97f/500x500.jpg"),
        Song(id: 15, nome: "Milagre", artista: "Rosa de Saron", capa: "https://cdns-images.dzcdn.net/images/cover/3b11db917b89ef2d1d8e7cbfb960a60e/500x500.jpg"),
        Song(id: 16, nome: "Quando Entrares na Minha Casa", artista: "Cantores de Deus", capa: "https://cdns-images.dzcdn.net/images/cover/6ec46d0b21ff45a0cb3d51eab9244b1e/500x500.jpg"),
        Song(id: 17, nome: "Imensurável", artista: "Thiago Brado", capa: "https://cdns-images.dzcdn.net/images/cover/1e3501cc4d5359ab8ce3437a3b74761f/500x500.jpg"),
        Song(id: 18, nome: "Santo Espírito", artista: "Gabriela Rocha", capa: "https://cdns-images.dzcdn.net/images/cover/2fa9472db11c54a9983850bb449f69c1/500x500.jpg"),
        Song(id: 19, nome: "Seja Luz", artista: "Tony Allysson", capa: "https://cdns-images.dzcdn.net/images/cover/8f8aa3ae31492631322618579a5e57d5/500x500.jpg"),
        Song(id: 20, nome: "Teu Amor Me Sustenta", artista: "Walmir Alencar", capa: "https://cdns-images.dzcdn.net/images/cover/3b5f9d14a3b3783a14dc37d6217fc8fd/500x500.jpg")
    ]
    
    
    
    var body: some View {
        
        // Background Gradient
        NavigationStack {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [.green, .black]),
                    startPoint: .top,
                    endPoint: .center
                )
                .edgesIgnoringSafeArea(.all)
                
                // Tela Inicial
                ScrollView {
                    Image ("ImagemPrincipal")
                        .resizable()
                        .frame(width: 200, height: 200)
                        .cornerRadius(8)
                    
                    
                    VStack (alignment: .leading) {
                        Text("Músicas")
                            .foregroundColor(.white)
                            .font(.system(size: 50, weight: .bold))
                            .padding()
                        
                        
                        // Foto Pequena Abaixo da Logo
                        HStack {
                            Image("ImagemPequena")
                                .resizable()
                                .frame(width: 30, height: 30)
                            
                            Text("Luiz Felipe")
                                .foregroundColor(.white)
                                .font(.headline)
                            
                        }
                        .padding()
                        .offset(y: -20)
                        
                        // Repetição para Músicas
                        VStack {
                            ForEach(arrayMusicas) { i in
                                NavigationLink(destination: SongView()) {
                                    HStack{
                                        AsyncImage(url: URL(string: i.capa)) { i in
                                            i.resizable()
                                        } placeholder: {
                                            ProgressView()
                                        }
                                        .frame(width: 65, height:65)
                                        
                                        VStack {
                                            
                                            Text(i.nome)
                                                .foregroundColor(.white)
                                            
                                            Text(i.artista)
                                                .foregroundColor(.white)
                                        }
                                        .padding()
                                        
                                        // Três Pontos na Frente das Músicas
                                        Spacer()
                                        Image(systemName: "ellipsis")
                                            .foregroundColor(.white)
                                        
                                    }
                                    .padding()
                                    
                                }
                                
                            }
                            // Sugeridos
                            Text ("Sugeridos")
                                .foregroundColor(.white)
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .offset(x: -100, y: 20)
                            
                            ScrollView(.horizontal) {
                                HStack {
                                    
                                    AsyncImage(url: URL(string: "https://cdn-images.dzcdn.net/images/cover/476aaae236e717b95ef64a49dca7806c/1900x1900-000000-80-0-0.jpg"))
                                    { image in
                                        image
                                            .resizable()
                                            .frame(width: 300, height: 300)
                                        
                                        
                                    } placeholder: {
                                        ProgressView()
                                    }
                                    
                                    AsyncImage(url: URL(string: "https://cdn-images.dzcdn.net/images/cover/603da0e49862bf762966ca8f7069a8b9/0x1900-000000-80-0-0.jpg"))
                                    { image in
                                        image
                                            .resizable()
                                            .frame(width: 300, height: 300)
                                        
                                    } placeholder: {
                                        ProgressView()
                                    }
                                    
                                    AsyncImage(url: URL(string: "https://cdn-images.dzcdn.net/images/cover/71191d4aed48044e727c2d94bcf8fd75/0x1900-000000-80-0-0.jpg"))
                                    { image in
                                        image
                                            .resizable()
                                            .frame(width: 300, height: 300)
                                        
                                    } placeholder: {
                                        ProgressView()
                                    }
                                    
                                }
                                .padding()
                                
                            }
                        }
                        .offset(y:-25)
                    }
                }
            
            }
        }
    }
}

#Preview {
    ContentView()
}
