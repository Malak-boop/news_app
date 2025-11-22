import 'package:dio/dio.dart';

import '../models/user_model.dart';

class UserServices {
  static Dio dio = Dio();

  static Future<News_App_Model> Serv({required String category}) async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=cb9c4cc7ca9a42d0a243f09ff982cb37",
      );
      return News_App_Model.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError);
    } catch (otherError) {
      throw Exception(otherError);
    }
  }
}
