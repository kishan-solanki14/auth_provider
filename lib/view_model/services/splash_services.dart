import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mvvm_flutter/model/usermodel.dart';
import 'package:mvvm_flutter/utilis/routes/routes_name.dart';
import 'package:mvvm_flutter/view_model/user_view_model.dart';
import 'dart:developer' as dev;

class SplashServices {
  Future<UserModel> getUserDate() => UserViewModel().getUser();
  void checkAuthentication(BuildContext context) async {
    getUserDate().then((value) async {
      dev.log("the token is ${value.token}");
      value.token == 'null' || value.token == ''
          ? await Future.delayed(const Duration(seconds: 5), () {
              Navigator.pushNamed(context, RoutesName.login);
            })
          : await Future.delayed(const Duration(seconds: 5), () {
              Navigator.pushNamed(context, RoutesName.home);
            });
    }).onError((error, stackTrace) {
      if (kDebugMode) {
        print(error.toString());
      }
    });
  }
}
