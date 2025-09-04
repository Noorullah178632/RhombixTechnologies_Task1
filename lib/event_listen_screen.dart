import 'package:alert_app_college/add_event_screen.dart';
import 'package:alert_app_college/event_detail_screen.dart';
import 'package:alert_app_college/event_model.dart';
import 'package:flutter/material.dart';

class EventListenScreen extends StatefulWidget {
  const EventListenScreen({super.key});

  @override
  State<EventListenScreen> createState() => _EventListenScreenState();
}

class _EventListenScreenState extends State<EventListenScreen> {
  final List<EventModel> events = [
    EventModel(
      title: "Welcome Party",
      date: "Sept 5, 2025",
      description:
          "Kick off the new semester with music, food, and fun! Meet fellow students and faculty.",
    ),
    EventModel(
      title: "Math 101 Quiz",
      date: "Sept 10, 2025",
      description:
          "First quiz covering chapters 1-3. Bring your student ID and a calculator.",
    ),
    EventModel(
      title: "Library Workshop",
      date: "Sept 15, 2025",
      description:
          "Learn how to access online journals, databases, and other research tools effectively.",
    ),
    EventModel(
      title: "Career Fair",
      date: "Sept 20, 2025",
      description:
          "Connect with top employers from various industries. Bring copies of your resume.",
    ),
    EventModel(
      title: "CS Guest Lecture",
      date: "Sept 25, 2025",
      description:
          "Dr. Jane Smith from TechCorp will discuss the future of Artificial Intelligence.",
    ),
    EventModel(
      title: "Blood Drive",
      date: "Oct 1, 2025",
      description:
          "Donate blood and save lives. Sign up in the student union building. Walk-ins welcome.",
    ),
    EventModel(
      title: "Midterm Exams",
      date: "Oct 10, 2025",
      description:
          "Check your schedule for exam times and locations. Good luck!",
    ),
    EventModel(
      title: "Basketball Tryouts",
      date: "Oct 15, 2025",
      description:
          "Tryouts for the college team at the main gym at 4 PM. Bring your sports gear.",
    ),
    EventModel(
      title: "Film Screening",
      date: "Oct 20, 2025",
      description:
          "Free screening of a classic movie in the auditorium. Popcorn provided!",
    ),
    EventModel(
      title: "Project Deadline",
      date: "Dec 15, 2025",
      description:
          "Deadline for all final year projects. Submit to your department head by 5 PM.",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Campus Event"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: events.length,
        itemBuilder: (context, index) {
          final event = events[index];
          return Padding(
            padding: EdgeInsets.all(14),
            child: Card(
              child: ListTile(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (BuildContext context) =>
                          EventDetailsScreen(event: event),
                    ),
                  );
                },
                title: Text(
                  event.title,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.0),
                ),
                subtitle: Text(
                  event.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 14.0, color: Colors.grey.shade700),
                ),
                trailing: Text(
                  event.date,
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newEvent = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (BuildContext context) => AddEventScreen(),
            ),
          );
          if (newEvent != null) {
            events.insert(0, newEvent);
            setState(() {});
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
