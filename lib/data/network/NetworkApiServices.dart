import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:mvvm_flutter/data/app_exceptions.dart';
import 'package:mvvm_flutter/data/network/baseApiServices.dart';

class NetworkApiServices extends BaseApiSerivces {
  @override
  Future getGetApiResonse(String url) async {
    dynamic responseJson;
    try {
      final response =
          await http.get(Uri.parse(url)).timeout(Duration(seconds: 10));
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException("No Internet Communication");
    }
    return responseJson;
  }

  @override
  Future getPostApiResponse(String url, dynamic data) async {
    dynamic responseJson;
    try {
      final Response response = await http
          .post(Uri.parse(url), body: data)
          .timeout(const Duration(seconds: 30));
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException("No Internet Communication");
    }
    return responseJson;
  }

  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 400:
        throw BadRequestException(response.body);
      case 404:
        throw UnauthorisedException(response.body);
      case 500:
      default:
        throw FetchDataException(
            "Error occured while communicating with server" +
                "with status code" +
                response.statusCode.toString());
    }
  }
}
