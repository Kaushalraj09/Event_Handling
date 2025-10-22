class Event {
  final String imagePath;
  final String title;
  final String description;
  final String location;
  final String duration;
  final String punchLine1;
  final String punchLine2;
  final List<int> categoryIds;
  final List<String> galleryImages;
  final DateTime eventDate; // <-- ADDED THIS

  const Event({
    required this.imagePath,
    required this.title,
    required this.description,
    required this.location,
    required this.duration,
    required this.punchLine1,
    required this.punchLine2,
    required this.categoryIds,
    required this.galleryImages,
    required this.eventDate, // <-- ADDED THIS
  });
}

final fiveKmRunEvent = Event(
    imagePath: "assets/event_images/marathon.jpg",
    title: "5 Kilometer Downtown Run",
    description: "",
    location: "Nehru park, Chanakyapuri",
    duration: "2h",
    punchLine1: "Marathon!",
    punchLine2: "The latest fad in foodology, get the inside scoup.",
    galleryImages: [
      "assets/event_images/run1.jpeg",
      "assets/event_images/run2.jpeg",
    ],
    categoryIds: [0, 3],
    eventDate: DateTime(2025, 10, 22, 17, 30)); // <-- ADDED DATE

final meetupEvent = Event(
    imagePath: "assets/event_images/meetup.jpg",
    title: "New Rules in Campus",
    description:
        "Guest list fill up fast so be sure to apply before handto secure a spot.",
    location: "Confreence Hall",
    duration: "1H",
    punchLine1: "New rules in campus!",
    punchLine2: "Get update with all the new changes happening.",
    categoryIds: [0, 2],
    galleryImages: [
      "assets/event_images/meet1.jpeg",
      "assets/event_images/meet2.jpeg",
    ],
    eventDate: DateTime(2025, 10, 25, 10, 0)); // <-- ADDED DATE

final musicConcert = Event(
    imagePath: "assets/event_images/music_concert.jpeg",
    title: "Arijit Music Concert",
    description: "Listen to Arijit's latest compositions.",
    location: "D.Y. Patil Stadium",
    duration: "5h",
    punchLine1: "Music Lovers!",
    punchLine2: "The latest fad in foodology, get the inside scoup.",
    galleryImages: [],
    categoryIds: [0, 1],
    eventDate: DateTime(2025, 11, 1, 19, 0)); // <-- ADDED DATE

final sports = Event(
    imagePath: ("assets/event_images/sports.jpeg"),
    title: "Anuual Sports Day",
    description: "",
    location: "NSIC Ground, Okhla",
    duration: "2d",
    punchLine1: "Sports!",
    punchLine2: "Let's explore the your physical strength.",
    galleryImages: [
      'assets/event_images/sportsday1.jpeg',
      'assets/event_images/sportsday2.jpeg',
    ],
    categoryIds: [0, 3],
    eventDate: DateTime(2025, 11, 5, 9, 0)); // <-- ADDED DATE

final sports2 = Event(
    imagePath: "assets/event_images/golf_competition.jpeg",
    title: "Season 2 Golf Estate",
    description: "",
    location: "NSIC Ground, Okhla",
    duration: "1d",
    punchLine1: "Golf!",
    punchLine2: "The latest fad in foodology, get the inside scoup.",
    galleryImages: [],
    categoryIds: [0, 3],
    eventDate: DateTime(2025, 11, 10, 11, 0)); // <-- ADDED DATE

final cultural = Event(
    imagePath: ('assets/event_images/cultural.jpg'),
    title: "Cultural Fest 2025",
    description: "",
    location: "Main Auditorium",
    duration: "1d",
    punchLine1: "Cultural Events!",
    punchLine2: "let's explore the art and culture around us.",
    galleryImages: [],
    categoryIds: [0, 4],
    eventDate: DateTime(2025, 11, 15, 14, 0)); // <-- ADDED DATE

final coding = Event(
    imagePath: "assets/event_images/coding.jpeg",
    title: "Coding Contest",
    description: "",
    location: "Seminar Hall",
    duration: "1d",
    punchLine1: "Coding!",
    punchLine2: "let's explore the world of coding and programming.",
    galleryImages: [],
    categoryIds: [0, 5],
    eventDate: DateTime(2025, 11, 20, 10, 0)); // <-- ADDED DATE

final techtalks = Event(
    imagePath: ("assets/event_images/techtalks.jpg"),
    title: "Tech Talks 2k25",
    description: "",
    location: "Conference Hall",
    duration: "1d",
    punchLine1: "tech Talks!",
    punchLine2: "let's explore the latest technology around us.",
    galleryImages: [],
    categoryIds: [0, 6],
    eventDate: DateTime(2025, 11, 22, 15, 0)); // <-- ADDED DATE

final arts = Event(
    imagePath: "assets/event_images/art.jpeg",
    title: "Art Exhibition 2k25",
    description: "",
    location: "Art Gallery",
    duration: "1d",
    punchLine1: "Art Lovers!",
    punchLine2: "Let's explore the art around us.",
    galleryImages: [],
    categoryIds: [0, 7],
    eventDate: DateTime(2025, 11, 25, 12, 0)); // <-- ADDED DATE

final events = [
  fiveKmRunEvent,
  meetupEvent,
  musicConcert,
  sports,
  sports2,
  cultural,
  coding,
  techtalks,
  arts,
];
