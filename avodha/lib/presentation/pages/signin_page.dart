import 'package:avodha/core/colors.dart';
import 'package:avodha/presentation/controllers/home_controller.dart';
import 'package:avodha/presentation/pages/widgets/custom_gradient_button.dart';
import 'package:avodha/presentation/pages/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FetchDataPage extends StatefulWidget {
  const FetchDataPage({super.key});

  @override
  State<FetchDataPage> createState() => _FetchDataPageState();
}

class _FetchDataPageState extends State<FetchDataPage> {
  final TextEditingController controller = TextEditingController();
  final HomeController homeController = Get.put(HomeController());

  final formKey = GlobalKey<FormState>();
  

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Obx(() {
        return 
        Form(
          key: formKey,
          child:  Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 10),
            child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Git Data",
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 30),
              CustomTextfield(hintText: "Username", controller: controller),
              SizedBox(height: 18),
              homeController.isDataLoading.value == false
                  ? CustomGradientButton(
                      buttonText: "Fetch Profile",
                      onPressed: () {
                        if(formKey.currentState!.validate()){
                          homeController.fetchMethod(
                            context: context,
                          username: controller.text.trim(),
                        );
                        }
                        
                      },
                    )
                  : CustomGradientButton(
                      buttonText: "Fetching...",
                      onPressed: () {},
                    ),
                    SizedBox(height: 8,),
              homeController.isDataLoading.value
                  ? SizedBox(
                      height: 15,
                      width: 120,
                      child: LinearProgressIndicator(color: AppPallete.gradient1),
                    )
                  : SizedBox.shrink(),
            ],
                    ),
          ));
       
      }),
    );
  }
}
