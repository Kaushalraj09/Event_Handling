import 'package:flutter/material.dart';
import 'package:localeventsapp/styleguide.dart';

import '../../model/event.dart';

// Helper map to get month abbreviations
const _months = {
  1: 'JAN',
  2: 'FEB',
  3: 'MAR',
  4: 'APR',
  5: 'MAY',
  6: 'JUN',
  7: 'JUL',
  8: 'AUG',
  9: 'SEP',
  10: 'OCT',
  11: 'NOV',
  12: 'DEC'
};

class EventWidget extends StatefulWidget {
  final Event event;

  const EventWidget({Key? key, required this.event}) : super(key: key);

  @override
  EventWidgetState createState() => EventWidgetState();
}

class EventWidgetState extends State<EventWidget> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    // Get the formatted date
    final month = _months[widget.event.eventDate.month];
    final day = widget.event.eventDate.day;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 200),
        scale: _isHovered ? 1.02 : 1.0,
        child: Card(
          margin: const EdgeInsets.symmetric(vertical: 20),
          elevation: _isHovered ? 12 : 4,
          color: Colors.white,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(24))),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                ClipRRect(
                  borderRadius: BorderRadius.all(
                    Radius.circular(30),
                  ),
                  child: Image.asset(
                    widget.event.imagePath,
                    height: 150,
                    fit: BoxFit.fitWidth,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8.0, left: 8.0),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        flex: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              widget.event.title,
                              style: eventTitleTextStyle,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            FittedBox(
                              child: Row(
                                children: <Widget>[
                                  Icon(Icons.location_on),
                                  SizedBox(
                                    width: 5,
                                  ),
                                  Text(
                                    widget.event.location,
                                    style: eventLocationTextStyle,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      // --- MODIFICATION: Replaced Expanded with a Column ---
                      Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            // Display Date
                            Text(
                              "$month",
                              textAlign: TextAlign.right,
                              style: eventLocationTextStyle.copyWith(
                                fontWeight: FontWeight.w900,
                                fontSize: 18,
                              ),
                            ),
                            Text(
                              "$day",
                              textAlign: TextAlign.right,
                              style: eventLocationTextStyle.copyWith(
                                fontWeight: FontWeight.w900,
                                fontSize: 18,
                              ),
                            ),
                            // Display Duration
                            Text(
                              widget.event.duration.toUpperCase(),
                              textAlign: TextAlign.right,
                              style: eventLocationTextStyle.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // --- END OF MODIFICATION ---
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
