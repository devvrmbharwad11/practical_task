import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:knovator_task/data/model/postmodel.dart';
import 'package:knovator_task/service/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Postcontroller extends GetxController {
  var posts = <Post>[].obs;
  var postDeatils = <Post>[].obs;
  var readPosts = <int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    loadReadPosts();
    fetchpost();
  }

  Future<void> loadReadPosts() async {
    final prefs = await SharedPreferences.getInstance();
    final readPostsList = prefs.getStringList('readPosts') ?? [];
    readPosts.addAll(readPostsList.map((id) => int.parse(id)).toSet());
  }

  Future<void> saveReadPosts() async {
    final prefs = await SharedPreferences.getInstance();
    final readPostsList = readPosts.toList().map((id) => id.toString()).toList();
    await prefs.setStringList('readPosts', readPostsList);
  }

  void readbyId(int postId) {
    if (!readPosts.contains(postId)) {
      readPosts.add(postId);
      saveReadPosts();
    }
  }

  Future<void> fetchpost() async {
    final response = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/posts/"),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'Accept': 'application/json',
      },
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      var data = jsonDecode(response.body);
      logger.i(data);
      posts.value = List<Post>.from(data.map((e) => Post.fromJson(e)));
    } else {
      logger.e('Request failed with status: ${response.statusCode}');
      logger.e('somethings went wrong');
    }
  }

  Future<void> fetchpostbyid(int postid) async {
    final response = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/posts/$postid"),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'Accept': 'application/json',
      },
    );
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      logger.i(data);
      postDeatils.value = [Post.fromJson(data)];
    } else {
      logger.e('Request failed with status: ${response.statusCode}');
      logger.e('somethings went wrong');
    }
  }
}