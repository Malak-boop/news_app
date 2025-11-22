class NewsModel {
  final String title;
  final String description;
  final String Image;
  final String url;

  NewsModel({
    required this.Image,
    required this.description,
    required this.title,
    required this.url,
  });
}

class News_App_Model {
  List<NewsModel> articles;

  News_App_Model({required this.articles});

  factory News_App_Model.fromJson(Map<String, dynamic> json) {
    List<NewsModel> articlesList = json["articles"].map<NewsModel>((article) {
      return NewsModel(
        Image: article["urlToImage"] ?? " ",
        description: article["description"] ?? " ",
        title: article["title"] ?? " ",
        url: article["url"] ?? " ",
      );
    }).toList();
    return News_App_Model(articles: articlesList);
  }
}
