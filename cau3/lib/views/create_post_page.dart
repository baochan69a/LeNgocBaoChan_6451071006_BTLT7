import 'package:flutter/material.dart';
import '../services/api_service.dart';

class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController bodyController = TextEditingController();

  String result = '';
  bool isLoading = false;

  void submitPost() async {
    setState(() {
      isLoading = true;
      result = '';
    });

    try {
      final response = await ApiService.createPost(
        titleController.text,
        bodyController.text,
      );

      setState(() {
        result = 'Post created successfully\nResponse: $response';
      });
    } catch (e) {
      setState(() {
        result = 'Error: $e';
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Post')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: bodyController,
              decoration: const InputDecoration(labelText: 'Body'),
            ),
            const SizedBox(height: 20),
            isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: submitPost,
                    child: const Text('Submit'),
                  ),
            const SizedBox(height: 20),
            Text(result),
            SizedBox(height: 20),
            Text('6451071006'),
          ],
        ),
      ),
    );
  }
}
