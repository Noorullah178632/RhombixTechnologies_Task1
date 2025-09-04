import 'package:alert_app_college/event_model.dart';
import 'package:flutter/material.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  // 1. Create the controllers
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  // 2. Important: Dispose the controllers when the widget is removed
  @override
  void dispose() {
    _titleController.dispose();
    _dateController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  //make the function for submit the foam
  void submit() {
    if (_titleController.text.isEmpty ||
        _dateController.text.isEmpty ||
        _descriptionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please fill all the field"),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        ),
      );
      return;
    }
    EventModel eventModel = EventModel(
      title: _titleController.text,
      date: _dateController.text,
      description: _descriptionController.text,
    );
    Navigator.of(context).pop(eventModel);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("You Data has been added"),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Event'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Title Text Field
            TextField(
              controller: _titleController, // Assign controller
              decoration: const InputDecoration(
                labelText: 'Event Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16.0),
            // Date Text Field
            TextField(
              controller: _dateController, // Assign controller
              decoration: const InputDecoration(
                labelText: 'Date (e.g., Sept 5, 2025)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16.0),
            // Description Text Field
            TextField(
              controller: _descriptionController, // Assign controller
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 24.0),
            // Submit Button
            ElevatedButton(
              onPressed: () {
                submit();
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                child: Text('Add Event', style: TextStyle(fontSize: 18.0)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
