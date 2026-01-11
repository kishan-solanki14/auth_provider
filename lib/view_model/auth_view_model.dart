import 'package:flutter/material.dart';
import 'package:mvvm_flutter/model/usermodel.dart';
import 'package:mvvm_flutter/repository/auth_repository.dart';
import 'package:mvvm_flutter/utilis/routes/routes_name.dart';
import 'dart:developer' as dev;
import 'package:mvvm_flutter/utilis/utils.dart';
import 'package:mvvm_flutter/view_model/user_view_model.dart';
import 'package:provider/provider.dart';

class AuthViewModel with ChangeNotifier {
  final AuthRepository _myRepo = AuthRepository();
  bool _loading = false;
  bool get loading => _loading;

  bool _signUpLoading = false;
  bool get signUpLoading => _signUpLoading;

  void setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  void setSignUpLoading(bool value) {
    _signUpLoading = value;
    notifyListeners();
  }

  Future<void> loginApi(dynamic data, BuildContext context) async {
    setLoading(true);

    try {
      final token = await _myRepo.loginApi(data);
      setLoading(false);

      dev.log("Login API token: $token");

      if (token.isNotEmpty) {
        // Save the token
        UserModel user = UserModel(token: token);
        await Provider.of<UserViewModel>(context, listen: false).saveUser(user);

        // Navigate to home
        Navigator.pushNamed(context, RoutesName.home);
      } else {
        Utils.flushBarErrorMessage('Login failed. Please try again.', context);
      }
    } catch (error) {
      setLoading(false);
      Utils.flushBarErrorMessage(error.toString(), context);
      dev.log(error.toString());
    }
  }

  Future<void> signUpApi(dynamic data, BuildContext context) async {
    setSignUpLoading(true);
    _myRepo.signUpApi(data).then((value) {
      dev.log("object of login api rewsponwe$value");

      setSignUpLoading(false);
      Utils.flushBarErrorMessage(value, context);
      dev.log(value.toString());
      if (value != null) {
        Navigator.pushNamed(context, RoutesName.login);
      }
    }).onError((error, stackTrace) {
      setSignUpLoading(false);
      Utils.flushBarErrorMessage(error.toString(), context);
      dev.log(error.toString());
    });
  }
}
