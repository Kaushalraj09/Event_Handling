import 'package:flutter/material.dart';
import 'package:localeventsapp/model/category.dart';
import 'package:localeventsapp/model/event.dart';
import 'package:localeventsapp/styleguide.dart';
import 'package:localeventsapp/ui/event_details/event_details_page.dart';
import 'package:localeventsapp/ui/homepage/event_widget.dart';

class CategoryEventsPage extends StatelessWidget {
  final Category category;

  const CategoryEventsPage({Key? key, required this.category})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Filter the global events list based on the category passed to this page
    final categoryEvents = events
        .where((event) => event.categoryIds.contains(category.categoryId))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category.name), // Show the category name in the AppBar
        backgroundColor: Theme.of(context).primaryColor,
        titleTextStyle: categoryTextStyle.copyWith(fontSize: 20),
        iconTheme: const IconThemeData(color: Colors.white), // White back arrow
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        // Use ListView.builder for potentially long lists of events
        child: ListView.builder(
          itemCount: categoryEvents.length,
          itemBuilder: (context, index) {
            final event = categoryEvents[index];
            // Make each EventWidget tappable to navigate to details
            return GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => EventDetailsPage(event: event),
                  ),
                );
              },
              child: EventWidget(event: event),
            );
          },
        ),
      ),
    );
  }
}
