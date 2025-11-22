
import 'package:flutter/cupertino.dart';

import '../models/user_model.dart';
import '../services/user_services.dart';

class UserProvider extends ChangeNotifier {
  News_App_Model? news_app_model;

  Future<void> prov({required String Category}) async {
    news_app_model = await UserServices.Serv(category:Category);
    notifyListeners();
  }

}
