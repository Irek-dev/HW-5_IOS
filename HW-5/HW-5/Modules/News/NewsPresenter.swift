import Foundation

protocol NewsPresentationLogic: AnyObject {
    func presentNews(_ articles: [ArticleModel])
}

final class NewsPresenter: NewsPresentationLogic {

    weak var view: NewsDisplayLogic?

    func presentNews(_ articles: [ArticleModel]) {
        view?.displayNews(articles)
    }
}
