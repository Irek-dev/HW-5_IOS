import Foundation

final class ArticleManager {

    var articles: [ArticleModel] = [] {
        didSet {
            onArticlesUpdated?()
        }
    }

    var onArticlesUpdated: (() -> Void)?

    private let decoder = JSONDecoder()
    private var newsPage = NewsPage()

    private func getURL(_ rubric: Int, _ pageIndex: Int) -> URL? {
        URL(string: "https://news.myseldon.com/api/Section?rubricId=\(rubric)&pageSize=8&pageIndex=\(pageIndex)")
    }

    func fetchNews() {
        guard let url = getURL(4, 1) else { return }

        print("FETCH STARTED")

        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in

            if let error = error {
                print("ERROR:", error)
                return
            }

            if
                let self = self,
                let data = data
            {
                print("DATA RECEIVED:", data.count)

                if var newsPage = try? self.decoder.decode(NewsPage.self, from: data) {
                    print("DECODE SUCCESS:", newsPage.news?.count ?? 0)

                    newsPage.passTheRequestId()
                    self.articles = newsPage.news ?? []
                } else {
                    print("DECODE FAILED")
                }
            }

        }.resume()
    }

}
