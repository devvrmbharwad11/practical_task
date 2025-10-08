import 'package:flutter/material.dart';
import 'package:knovator_task/data/controller/postcontroller.dart';
import 'package:get/get.dart';
import 'package:knovator_task/screens/postdeatilscreens.dart';

class Postscreen extends StatelessWidget {
  Postscreen({super.key});
  final Postcontroller controller = Get.put(Postcontroller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Post")),
      body: Obx(
            () => controller.posts.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
          itemCount: controller.posts.length,
          itemBuilder: (context, index) {
            var post = controller.posts[index];
            return Padding(
              padding: const EdgeInsets.all(10.0),
              child: Obx(
                    () => ListTile(
                  onTap: () {
                    controller.readbyId(post.id);
                    Get.to(Postdeatilscreens(postId: post.id));
                    controller.fetchpostbyid(post.id);
                  },
                  leading: const Icon(Icons.post_add),
                  title: Text(post.title),
                  shape: const OutlineInputBorder(),
                  tileColor: controller.readPosts.contains(post.id)
                      ? Colors.grey[300]
                      : Colors.white,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}