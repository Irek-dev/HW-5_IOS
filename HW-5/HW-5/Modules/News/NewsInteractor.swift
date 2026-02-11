import Foundation

protocol NewsBusinessLogic {
    func loadNews()
}

final class NewsInteractor: NewsBusinessLogic {

    var presenter: NewsPresentationLogic?

    private let articleManager = ArticleManager()

    func loadNews() {

        articleManager.onArticlesUpdated = { [weak self] in
            guard let self = self else { return }
            self.presenter?.presentNews(self.articleManager.articles)
        }

        articleManager.fetchNews()
    }
}
