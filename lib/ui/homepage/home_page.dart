import 'package:flutter/material.dart';
import 'package:localeventsapp/model/category.dart';
import 'package:localeventsapp/model/event.dart';
import 'package:localeventsapp/styleguide.dart';
import 'package:localeventsapp/ui/event_details/event_details_page.dart';
import 'package:provider/provider.dart';

import '../../app_state.dart';
import 'category_widget.dart';
import 'event_widget.dart';
import 'home_page_background.dart';
import 'category_events_page.dart'; // Import the new page

class HomePage extends StatelessWidget {
  // --- Ensure this field exists ---
  final String userName;

  // --- Ensure the constructor accepts and requires userName ---
  const HomePage({Key? key, required this.userName}) : super(key: key);
  // --- END OF CHANGE ---

  @override
  Widget build(BuildContext context) {
    // Determine a shorter display name (e.g., before '@')
    final displayName =
        userName.contains('@') ? userName.split('@')[0] : userName;

    return Scaffold(
      body: ChangeNotifierProvider<AppState>(
        create: (_) => AppState(),
        child: Stack(
          children: <Widget>[
            HomePageBackground(
              screenHeight: MediaQuery.of(context).size.height,
            ),
            SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32.0),
                      child: Row(
                        children: <Widget>[
                          // --- User Icon and Greeting ---
                          const Icon(
                            Icons.person_outline,
                            color: Color(0x99FFFFFF), // Match fadedTextStyle
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Hi, $displayName", // Display the user's name
                            style: fadedTextStyle,
                          ),

                          // --- Centered Title ---
                          Expanded(
                            child: Center(
                              child: Text(
                                "LOCAL EVENTS",
                                // --- THIS IS THE FIX ---
                                // Added the missing ')' before the comma
                                style: whiteHeadingTextStyle.copyWith(
                                    fontSize: 20),
                                // --- END OF FIX ---
                              ),
                            ),
                          ),

                          // --- Menu Button ---
                          PopupMenuButton<Category>(
                            icon: const Icon(
                              // Keep the menu icon appearance
                              Icons.menu,
                              color: Color.fromARGB(255, 230, 232, 225),
                              size: 40,
                            ),
                            tooltip:
                                "Select Category", // Optional: Adds hint text on hover
                            onSelected: (Category category) {
                              // Navigate to the new page when a category is selected from menu
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) =>
                                      CategoryEventsPage(category: category),
                                ),
                              );
                            },
                            itemBuilder: (BuildContext context) {
                              // Build the list of menu items from all categories except "All" (ID 0)
                              return categories
                                  .where(
                                      (c) => c.categoryId != 0) // Exclude "All"
                                  .map((Category category) {
                                return PopupMenuItem<Category>(
                                  value: category,
                                  child: Row(
                                    children: <Widget>[
                                      Icon(
                                        category.icon,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                      const SizedBox(width: 10),
                                      Text(category.name),
                                    ],
                                  ),
                                );
                              }).toList();
                            },
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 32.0),
                      child: Text(
                        "What's Up",
                        style: whiteHeadingTextStyle,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24.0),
                      child: Consumer<AppState>(
                        builder: (context, appState, _) =>
                            SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: <Widget>[
                              // --- IMPORTANT CHANGE: Show ALL category buttons again ---
                              for (final category
                                  in categories) // Removed the .where filter
                                CategoryWidget(category: category)
                              // --- END OF CHANGE ---
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Consumer<AppState>(
                        builder: (context, appState, _) {
                          // This logic filters events based on the button selected in the horizontal row
                          final eventsToShow = appState.selectedCategoryId == 0
                              ? events
                              : events.where((e) => e.categoryIds
                                  .contains(appState.selectedCategoryId));

                          return Column(
                            children: <Widget>[
                              for (final event in eventsToShow)
                                GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            EventDetailsPage(event: event),
                                      ),
                                    );
                                  },
                                  child: EventWidget(
                                    event: event,
                                  ),
                                )
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
