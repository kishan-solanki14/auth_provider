import 'package:mvvm_flutter/data/network/NetworkApiServices.dart';
import 'package:mvvm_flutter/data/network/baseApiServices.dart';
import 'package:mvvm_flutter/res/app_url.dart';
import 'dart:developer' as dev;

class AuthRepository {
  BaseApiSerivces _apiSerivces = NetworkApiServices();

  Future loginApi(dynamic data) async {
    dev.log('data is $data');

    try {
      dynamic response =
          await _apiSerivces.getPostApiResponse(AppUrl.loginEndPoint, data);

      dev.log("   Logiap line 16 ${response['token']}");

      if (response is Map<String, dynamic> && response.containsKey('token')) {
        return response['token'] as String;
      } else {
        throw Exception('Invalid response format');
      }
    }
    // return response['token'];
    catch (e) {
      dev.log('Login error $e');

      throw e;
    }
  }

  Future<dynamic> signUpApi(dynamic data) async {
    try {
      dynamic response = await _apiSerivces.getPostApiResponse(
          AppUrl.registerApiEndPoint, data);
      dev.log('helllooooo $response');
      dev.log('helllooooo ${response.runtimeType}');
      return response['token'];
    } catch (e) {
      throw e;
    }
  }
}
