import 'package:avodha/core/Errors/custon_snackbar.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class FetchDataServices {
  final _dio = Dio();

  Future<Response> fetchData (String username,BuildContext context) async{
    //try{
      final response = await _dio.get("https://api.github.com/users/$username");
      debugPrint("data : ${response.data}");
      return response;
    // }catch (e){
    //   showCustomSnackBar(context, e.toString());
    //   debugPrint(
    //     "fetch Error on service: $e"
    //   );
    // }
    // return null;
  }
}