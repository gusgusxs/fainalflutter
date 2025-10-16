import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/pocketbase_service.dart';

class PostEditPage extends StatefulWidget {
  final Post? post;
  const PostEditPage({super.key, this.post});

  @override
  State<PostEditPage> createState() => _PostEditPageState();
}

class _PostEditPageState extends State<PostEditPage> {
  final service = PocketBaseService();
  final titleCtrl = TextEditingController();
  final contentCtrl = TextEditingController();
  final authorCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.post != null) {
      titleCtrl.text = widget.post!.title;
      contentCtrl.text = widget.post!.content;
      authorCtrl.text = widget.post!.author;
    }
  }

  Future<void> save() async {
    final data = {
      'title': titleCtrl.text,
      'content': contentCtrl.text,
      'author': authorCtrl.text,
    };

    if (widget.post == null) {
      await service.addPost(data);
    } else {
      await service.updatePost(widget.post!.id, data);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(widget.post == null ? 'Create New Post' : 'Edit Post Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: titleCtrl,
              decoration: InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
                prefixIcon: const Icon(Icons.title),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: contentCtrl,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: 'Content',
                alignLabelWithHint: true,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
                prefixIcon: const Icon(Icons.description),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: authorCtrl,
              decoration: InputDecoration(
                labelText: 'Author',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
                prefixIcon: const Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: save,
                icon: const Icon(Icons.save),
                label: const Text('Save Post',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
