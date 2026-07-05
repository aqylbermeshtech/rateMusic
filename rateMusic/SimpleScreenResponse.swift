//
//  SimpleScreenResponse.swift
//  rateMusic
//
//  Created by Nurtore on 05.07.2026.
//


import UIKit

class BDUIViewController: UIViewController {
    private var collectionView: UICollectionView!
    private var components: [UIComponent] = []
    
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
        collectionView.register(HeaderCell.self, forCellWithReuseIdentifier: HeaderCell.reuseIdentifier)
    }
    
    private func loadJSON() {
        guard let url = Bundle.main.url(forResource: "screen_data", withExtension: "json") else { return }
        do {
            let data = try Data(contentsOf: url)
            let response = try JSONDecoder().decode(ScreenResponse.self, from: data)
            DispatchQueue.main.async { [weak self] in
                self?.title = response.screenName
                self?.components = response.components
                self?.collectionView.reloadData()
            }
        } catch {
            print("Ошибка парсинга BDUI JSON: \(error)")
        }
    }
}

extension BDUIViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return components.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let component = components[indexPath.item]
        switch component {
        case .header(let headerModel):
            guard let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: HeaderCell.reuseIdentifier,
                for: indexPath
            ) as? HeaderCell else { return UICollectionViewCell() }
            
            cell.titleLabel.text = headerModel.title
            return cell
            
        case .trackRow(let trackModel):
            guard let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: TrackRowCell.reuseIdentifier,
                for: indexPath
            ) as? TrackRowCell else { return UICollectionViewCell() }
            
            cell.titleLabel.text = trackModel.title
            cell.artistLabel.text = trackModel.artist
            cell.ratingLabel.text = "★ \(trackModel.rating)"
            cell.loadImage(from: trackModel.imageUrl)
            
            return cell
        }
    }
}
