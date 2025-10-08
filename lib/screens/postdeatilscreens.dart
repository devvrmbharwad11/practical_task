import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/controller/postcontroller.dart';

class Postdeatilscreens extends StatelessWidget {
  final int postId;

  Postdeatilscreens({super.key, required this.postId});

  @override
  Widget build(BuildContext context) {
    final Postcontroller controller = Get.find<Postcontroller>();

    return Scaffold(
      appBar: AppBar(title: Text("Post Details")),
      body: Obx(
        () => controller.postDeatils.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.all(10.0),
                child: Obx(
                  () => ListView.builder(
                    itemCount: controller.postDeatils.length,
                    itemBuilder: (context, index) {
                      var post = controller.postDeatils[index];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            post.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text("ID: ${post.id}"),
                          const SizedBox(height: 10),
                          Text(post.body),
                        ],
                      );
                    },
                  ),
                ),
              ),
      ),
    );
  }
}
