import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/api_service.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  List<Post> posts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadPosts();
  }

  Future<void> loadPosts() async {
    try {
      final data = await ApiService.fetchPosts();
      setState(() {
        posts = data;
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> refresh() async {
    await loadPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Cập nhật Appbar để hiện chữ Tin tức và mã số sinh viên
      appBar: AppBar(title: const Text('Tin tức - 6451071006')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: refresh,
              child: ListView.builder(
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  final post = posts[index];
                  return ListTile(title: Text(post.title));
                },
              ),
            ),
    );
  }
}
