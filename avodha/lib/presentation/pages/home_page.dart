import 'package:avodha/presentation/controllers/home_controller.dart';
import 'package:avodha/presentation/pages/widgets/git_text_row_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find<HomeController>();
    return Obx(() {
      final data = homeController.data.value;
      return Scaffold(
        appBar: AppBar(title: Text(homeController.data.value?.login ?? "")),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 6),
            child: Column(
              spacing: 16,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    data?.avatarUrl == ""
                        ? CircleAvatar(radius: 60, child: Icon(Icons.person))
                        : CircleAvatar(
                            radius: 60,
                            backgroundImage: NetworkImage(data?.avatarUrl ?? ""),
                          ),
                  ],
                ),
                SizedBox(height: 12),
                GitTextRowWidget(
                  title: "UserName",
                  data: data?.login ?? "No Name",
                ),
                GitTextRowWidget(title: "Name", data: data?.name ?? ""),
                GitTextRowWidget(title: "Bio", data: data?.bio ?? ""),
                GitTextRowWidget(title: "Followers", data: "${data?.followers}"),
                GitTextRowWidget(title: "Following", data: "${data?.following}"),
                GitTextRowWidget(
                  title: "No of Public Repo",
                  data: "${data?.publicRepos}",
                ),
                GitTextRowWidget(title: "Profile Link", data: "${data?.htmlUrl}"),
                SizedBox(height: 20,),
              ],
            ),
          ),
        ),
      );
    });
  }
}
