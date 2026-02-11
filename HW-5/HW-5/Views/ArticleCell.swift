import UIKit

final class ArticleCell: UITableViewCell {

    static let identifier = "ArticleCell"

    private let newsImageView = UIImageView()
    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let shimmerLayer = CAGradientLayer()

    private var currentTask: URLSessionDataTask?

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
        setupShimmer()
    }

    required init?(coder: NSCoder) {
        fatalError()
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        newsImageView.image = nil
        currentTask?.cancel()
        startShimmer()
    }

    private func setupUI() {

        newsImageView.contentMode = .scaleAspectFill
        newsImageView.clipsToBounds = true

        titleLabel.font = .boldSystemFont(ofSize: 16)
        titleLabel.numberOfLines = 2

        descriptionLabel.font = .systemFont(ofSize: 14)
        descriptionLabel.numberOfLines = 3
        descriptionLabel.textColor = .darkGray

        contentView.addSubview(newsImageView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(descriptionLabel)

        newsImageView.pinTop(to: contentView, 8)
        newsImageView.pinLeft(to: contentView, 16)
        newsImageView.setWidth(100)
        newsImageView.setHeight(80)

        titleLabel.pinTop(to: contentView, 8)
        titleLabel.pinLeft(to: newsImageView.trailingAnchor, 12)
        titleLabel.pinRight(to: contentView, 16)

        descriptionLabel.pinTop(to: titleLabel.bottomAnchor, 4)
        descriptionLabel.pinLeft(to: newsImageView.trailingAnchor, 12)
        descriptionLabel.pinRight(to: contentView, 16)
        descriptionLabel.pinBottom(to: contentView, 8, .lsOE)
    }


    private func setupShimmer() {
        shimmerLayer.colors = [
            UIColor.systemGray5.cgColor,
            UIColor.systemGray4.cgColor,
            UIColor.systemGray5.cgColor
        ]
        shimmerLayer.startPoint = CGPoint(x: 0, y: 0.5)
        shimmerLayer.endPoint = CGPoint(x: 1, y: 0.5)
        newsImageView.layer.addSublayer(shimmerLayer)
    }

    private func startShimmer() {
        shimmerLayer.frame = newsImageView.bounds

        let animation = CABasicAnimation(keyPath: "locations")
        animation.fromValue = [-1, -0.5, 0]
        animation.toValue = [1, 1.5, 2]
        animation.duration = 1
        animation.repeatCount = .infinity

        shimmerLayer.locations = [0, 0.5, 1]
        shimmerLayer.add(animation, forKey: "shimmer")
    }

    private func stopShimmer() {
        shimmerLayer.removeAllAnimations()
        shimmerLayer.removeFromSuperlayer()
    }

    func configure(with article: ArticleModel) {

        titleLabel.text = article.title
        descriptionLabel.text = article.announce

        guard let url = article.img?.url else { return }

        startShimmer()

        currentTask = URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in

            guard let self = self else { return }
            guard let data = data, let image = UIImage(data: data) else { return }
            
            //специально добавил задержку, чтобы можно было увидеть шимер
            DispatchQueue.main.asyncAfter(deadline: .now() + 10) {
                self.newsImageView.image = image
                self.stopShimmer()
            }
        }

        currentTask?.resume()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        shimmerLayer.frame = newsImageView.bounds
    }

}
    
