import UIKit

protocol NewsDisplayLogic: AnyObject {
    func displayNews(_ articles: [ArticleModel])
}

final class NewsViewController: UIViewController {

    private let tableView = UITableView()
    var interactor: NewsBusinessLogic?
    private var articles: [ArticleModel] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupVIP()
        interactor?.loadNews()
    }

    private func setupVIP() {
        let interactor = NewsInteractor()
        let presenter = NewsPresenter()

        self.interactor = interactor
        interactor.presenter = presenter
        presenter.view = self
    }

    private func setupUI() {
        view.backgroundColor = .white
        title = "News"

        view.addSubview(tableView)

        tableView.pin(to: view)

        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(ArticleCell.self, forCellReuseIdentifier: ArticleCell.identifier)
        tableView.rowHeight = 100
    }

}

extension NewsViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

        tableView.deselectRow(at: indexPath, animated: true)

        let article = articles[indexPath.row]

        let webVC = WebViewController()
        webVC.url = article.articleUrl

        navigationController?.pushViewController(webVC, animated: true)
    }

    func tableView(_ tableView: UITableView,
                   trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath)
    -> UISwipeActionsConfiguration? {

        let article = articles[indexPath.row]

        let shareAction = UIContextualAction(style: .normal, title: "Share") { [weak self] _, _, completion in

            guard let url = article.articleUrl else {
                completion(false)
                return
            }

            let activityVC = UIActivityViewController(activityItems: [url], applicationActivities: nil)

            self?.present(activityVC, animated: true)
            completion(true)
        }

        shareAction.backgroundColor = .systemBlue

        let config = UISwipeActionsConfiguration(actions: [shareAction])
        config.performsFirstActionWithFullSwipe = false
        return config
    }
}

extension NewsViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        articles.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        guard let cell = tableView.dequeueReusableCell(withIdentifier: ArticleCell.identifier, for: indexPath) as? ArticleCell else {
            return UITableViewCell()
        }

        let article = articles[indexPath.row]
        cell.configure(with: article)

        return cell
    }
}

extension NewsViewController: NewsDisplayLogic {

    func displayNews(_ articles: [ArticleModel]) {
        self.articles = articles
        DispatchQueue.main.async {
            self.tableView.reloadData()
        }
    }
}
