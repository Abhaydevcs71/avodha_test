import 'package:avodha/core/Errors/custon_snackbar.dart';
import 'package:avodha/models/git_data.dart';
import 'package:avodha/presentation/pages/home_page.dart';
import 'package:avodha/services/fetch_data_services.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/state_manager.dart';

class HomeController extends GetxController {


  final FetchDataServices _services = FetchDataServices();

  Rx<GitData?> data = Rx<GitData?>(null);

  RxBool isDataLoading = false.obs;

  Future<void> fetchMethod({
    required BuildContext context,
    required String username,
  }) async {
    isDataLoading.value = true;
    try{
      final response = await _services.fetchData(username,context);
      if(response.statusCode == 200){
      data.value = GitData.fromJson(response?.data);
      Get.to(HomePage());
      }
    }catch(e){
      showCustomSnackBar(context, "404 User Not Found");
      debugPrint("Fetch Error on controller: $e");
    }
    finally{
      isDataLoading.value = false;
    }
  }
}