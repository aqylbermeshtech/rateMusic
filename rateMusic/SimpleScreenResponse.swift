//
//  SimpleScreenResponse.swift
//  rateMusic
//
//  Created by Nurtore on 05.07.2026.
//


import UIKit

class BDUIViewController: UIViewController {
    
    private var collectionView: UICollectionView!
    private var tracks: [SimpleTrackModel] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        setupCollectionView()
        loadJSON()
    }
    
    private func setupCollectionView() {
        let config = UICollectionLayoutListConfiguration(appearance: .plain)
        let layout = UICollectionViewCompositionalLayout.list(using: config)
        
        collectionView = UICollectionView(frame: view.bounds, collectionViewLayout: layout)
        collectionView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        
        collectionView.dataSource = self
        view.addSubview(collectionView)
        
        collectionView.register(TrackRowCell.self, forCellWithReuseIdentifier: TrackRowCell.reuseIdentifier)
    }
    
    private func loadJSON() {
        guard let url = Bundle.main.url(forResource: "screen_data", withExtension: "json") else {
            print("Ошибка: Файл screen_data.json не найден")
            return
        }
        
        do {
            let data = try Data(contentsOf: url)
            let response = try JSONDecoder().decode(SimpleScreenResponse.self, from: data)
            
            self.title = response.screenName
            self.tracks = response.tracks
            self.collectionView.reloadData()
            
        } catch {
            print("Ошибка парсинга JSON: \(error)")
        }
    }
}

extension BDUIViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return tracks.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: TrackRowCell.reuseIdentifier,
            for: indexPath
        ) as? TrackRowCell else { return UICollectionViewCell() }
        
        let track = tracks[indexPath.item]
        cell.titleLabel.text = track.title
        cell.artistLabel.text = track.artist
        cell.ratingLabel.text = "★ \(track.rating)"
        
        cell.loadImage(from: track.imageUrl)
        
        return cell
    }
}
