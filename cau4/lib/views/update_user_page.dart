import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/api_service.dart';

class UpdateUserPage extends StatefulWidget {
  final int userId;

  const UpdateUserPage({super.key, required this.userId});

  @override
  State<UpdateUserPage> createState() => _UpdateUserPageState();
}

class _UpdateUserPageState extends State<UpdateUserPage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  void loadUser() async {
    try {
      final user = await ApiService.fetchUser(widget.userId);
      nameController.text = user.name;
      emailController.text = user.email;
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

  void updateUser() async {
    if (!_formKey.currentState!.validate()) return;

    final user = User(
      id: widget.userId,
      name: nameController.text,
      email: emailController.text,
    );

    try {
      final updatedUser = await ApiService.updateUser(widget.userId, user);

      nameController.text = updatedUser.name;
      emailController.text = updatedUser.email;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Update successful')));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update User')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: nameController,
                      decoration: const InputDecoration(labelText: 'Name'),
                      validator: (value) =>
                          value!.isEmpty ? 'Enter name' : null,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: emailController,
                      decoration: const InputDecoration(labelText: 'Email'),
                      validator: (value) =>
                          value!.isEmpty ? 'Enter email' : null,
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: updateUser,
                      child: const Text('Update'),
                    ),
                    SizedBox(height: 20),
                    Text('6451071006'),
                  ],
                ),
              ),
            ),
    );
  }
}
