import UIKit

class TrackRowCell: UICollectionViewCell {
    static let reuseIdentifier = "TrackRowCell"
    
    let titleLabel = UILabel()
    let artistLabel = UILabel()
    let ratingLabel = UILabel()
    let coverImageView = UIImageView()
    
    private var imageDownloadTask: URLSessionDataTask?
    
    override init(frame: CGRect) {
        super.init(frame: frame)

        coverImageView.layer.cornerRadius = 6
        coverImageView.clipsToBounds = true
        coverImageView.backgroundColor = .systemGray5
        coverImageView.contentMode = .scaleAspectFill
        
        titleLabel.font = .systemFont(ofSize: 16, weight: .semibold)
        artistLabel.font = .systemFont(ofSize: 14, weight: .regular)
        artistLabel.textColor = .secondaryLabel
        ratingLabel.textColor = .systemOrange
        
        let labelsStack = UIStackView(arrangedSubviews: [titleLabel, artistLabel])
        labelsStack.axis = .vertical
        labelsStack.spacing = 4

        let mainStack = UIStackView(arrangedSubviews: [coverImageView, labelsStack, ratingLabel])
        mainStack.axis = .horizontal
        mainStack.alignment = .center
        mainStack.spacing = 12
        
        contentView.addSubview(mainStack)
        mainStack.translatesAutoresizingMaskIntoConstraints = false
        
        // Настройка размеров через констрейнты
        NSLayoutConstraint.activate([
            coverImageView.widthAnchor.constraint(equalToConstant: 50),
            coverImageView.heightAnchor.constraint(equalToConstant: 50),
            
            mainStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            mainStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            mainStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            mainStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        imageDownloadTask?.cancel()
        coverImageView.image = nil
    }

    func loadImage(from urlString: String) {
        guard let url = URL(string: urlString) else { return }
        
        imageDownloadTask = URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let data = data, let image = UIImage(data: data) else { return }

            DispatchQueue.main.async {
                self?.coverImageView.image = image
            }
        }
        imageDownloadTask?.resume()
    }
}
