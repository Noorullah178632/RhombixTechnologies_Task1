import 'package:alert_app_college/event_model.dart';
import 'package:alert_app_college/notification.dart';
import 'package:flutter/material.dart';

class EventDetailsScreen extends StatelessWidget {
  // 1. Constructor that requires an EventModel object
  final EventModel event;
  const EventDetailsScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Details'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 2. Display the event title
            Text(
              event.title,
              style: const TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0), // Add some space
            // 3. Display the event date
            Text(
              event.date,
              style: TextStyle(fontSize: 16.0, color: Colors.grey[700]),
            ),
            const SizedBox(height: 16.0), // Add more space
            // 4. Display the full event description
            Text(event.description, style: const TextStyle(fontSize: 18.0)),
            SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: () async {
                  final uniqueId = '${event.title}${event.date}'.hashCode;
                  try {
                    await NotificationService().showNotification(
                      id: uniqueId,
                      title: "Campus Event: ${event.title}",
                      body: "Remember: ${event.date}",
                    );
                  } catch (e) {
                    print("Notification error: $e");
                    // Optional: Show error to user
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Could not send notification: $e"),
                      ),
                    );
                  }
                },
                child: const Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Text('Notify Me', style: TextStyle(fontSize: 18)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
