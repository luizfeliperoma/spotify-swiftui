//
//  ContentView.swift
//  Spotify-SwiftUI
//
//  Created by Turma02 on 07/07/25.
//

import SwiftUI

struct SongView: View {
    @State var musicas: Song = Song(id: 100, nome: "Null", artista: "Null", capa: "")
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [.black, .green]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                VStack(spacing: 30) {
                    
                    // Capa
                    AsyncImage(url: URL(string: "\(musicas.capa)")) { image in
                        image
                            .resizable()
                            .frame(width: 300, height: 300)
                            .cornerRadius(20)
                    } placeholder: {
                        ProgressView()
                            .frame(width: 300, height: 300)
                    }
                    
                    // Nome e artista
                    VStack(spacing: 5) {
                        Text("\(musicas.nome)")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        
                        Text("\(musicas.artista)")
                            .font(.headline)
                            .foregroundColor(.gray)
                    }
                    
                    // Barra Falsa
                    VStack {
                        Slider(value: .constant(0.3))
                            .accentColor(.white)
                        HStack {
                            Text("1:15")
                            Spacer()
                            Text("3:45")
                        }
                        .foregroundColor(.gray)
                        .font(.caption)
                    }
                    .padding(.horizontal, 30)
                    
                    // Botões Falsos
                    HStack(spacing: 40) {
                        Button(action: {}) {
                            Image(systemName: "backward.fill")
                                .font(.system(size: 30))
                                .foregroundColor(.white)
                        }
                        
                        Button(action: {}) {
                            Image(systemName: "play.circle.fill")
                                .font(.system(size: 60))
                                .foregroundColor(.white)
                        }
                        
                        Button(action: {}) {
                            Image(systemName: "forward.fill")
                                .font(.system(size: 30))
                                .foregroundColor(.white)
                        }
                    }
                    
                    Spacer()
                }
                .padding()
            }
        }
    }
}

#Preview {
    SongView()
}
