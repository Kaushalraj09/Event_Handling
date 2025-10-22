import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../model/event.dart';
import 'event_details_background.dart';
import 'event_details_content.dart';

class EventDetailsPage extends StatelessWidget {
  final Event event;

  const EventDetailsPage({Key? key, required this.event}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Provider<Event>.value(
        value: event,
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            EventDetailsBackground(),
            EventDetailsContent(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // This line will pop all routes until it gets to the first one,
          // which is your HomePage.
          Navigator.of(context).popUntil((route) => route.isFirst);
        },
        backgroundColor: Theme.of(context).primaryColor,
        child: Icon(Icons.home),
      ),
    );
  }
}
