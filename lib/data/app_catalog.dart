import 'package:flutter/material.dart';

class MiniApp {
  const MiniApp(this.name, this.category, this.icon, this.accent, this.description);
  final String name;
  final String category;
  final IconData icon;
  final Color accent;
  final String description;
}

const List<Map<String, dynamic>> _categoryData = [
  {
    'name': "Productivity & Focus", 'icon': Icons.work, 'color': Color(0xFF6366F1),
    'apps': [
      "Sticky Notes Board",
      "Daily To-Do Checklist",
      "Habit Streak Tracker",
      "Pomodoro Focus Timer",
      "Kanban Task Board",
      "Meeting Agenda Builder",
      "Local Cipher Vault",
      "Daily Gratitude Journal",
      "Typing Speed & WPM Test",
      "Eisenhower Priority Matrix",
    ],
  },
  {
    'name': "Money & Personal Finance", 'icon': Icons.payments, 'color': Color(0xFF10B981),
    'apps': [
      "Daily Expense Tracker",
      "Monthly Budget Planner",
      "Grocery Shopping Tally",
      "Group Trip Bill Splitter",
      "EMI & Loan Schedule Calculator",
      "Savings Goal Visual Jar",
      "Subscription Renewal Tracker",
      "Discount & Tax Checkout Helper",
      "Tip & Service Splitter",
      "Unit Price Value Comparator",
    ],
  },
  {
    'name': "Health, Fitness & Wellness", 'icon': Icons.favorite, 'color': Color(0xFFEC4899),
    'apps': [
      "Water Intake Tracker",
      "7-Minute Workout Visual Timer",
      "Guided Box-Breathing Animator",
      "BMI & Body Composition Gauge",
      "Daily Calorie & Macro Rings",
      "Intermittent Fasting Wheel",
      "Sleep Cycle & Wake-Up Calculator",
      "Step & Distance Estimator",
      "Cycle & Wellness Calendar",
      "Eye-Strain 20-20-20 Break Timer",
    ],
  },
  {
    'name': "Travel & Outdoor Tools", 'icon': Icons.travel_explore, 'color': Color(0xFF0EA5E9),
    'apps': [
      "Smart Packing List Generator",
      "Interactive Sun/Shadow Compass & Bearing Guide",
      "World Clock & Timezone Slider",
      "Fuel Cost & Trip Mileage Calculator",
      "SOS Screen & Morse Code Flasher",
      "Offline Travel Phrasebook",
      "Day-by-Day Trip Itinerary Builder",
      "Offline Multi-Currency Converter",
      "Golden Hour & Sun Angle Estimator",
      "Pace & ETA Travel Calculator",
    ],
  },
  {
    'name': "Study & Brain Training", 'icon': Icons.school, 'color': Color(0xFFF59E0B),
    'apps': [
      "Interactive Flip Flashcard Maker",
      "Scientific Calculator with History",
      "Interactive Color-Coded Periodic Table",
      "Math & Physics Formula Vault",
      "Essay Readability & Word Analyzer",
      "Speed Mental Math Trainer",
      "Weekly Study Timetable",
      "GPA / CGPA Calculator",
      "Morse Code & Braille Interactive Trainer",
      "Idioms & Word Roots Explorer",
    ],
  },
  {
    'name': "Creativity, Art & Design", 'icon': Icons.palette, 'color': Color(0xFFA855F7),
    'apps': [
      "Smooth Freehand Sketchpad",
      "16x16 Pixel Art Studio",
      "Interactive Color Palette & HEX/RGB Picker",
      "Live Gradient Wallpaper Previewer",
      "ASCII Banner Art Generator",
      "Fancy Unicode Font Styler",
      "Visual Rhythm Beat Pad & Metronome",
      "Aesthetic Quote Card Designer",
      "Step-by-Step Origami Diagrams",
      "Kaleidoscope Symmetry Mandala Drawer",
    ],
  },
  {
    'name': "Home & Everyday Life", 'icon': Icons.home, 'color': Color(0xFF14B8A6),
    'apps': [
      "Visual Grid & Alignment Tool",
      "Calibrated On-Screen Ruler",
      "Recipe Portion & Ingredient Scaler",
      "Multi-Timer for Cooking",
      "Home Electricity Cost Estimator",
      "Plant Watering Schedule Tracker",
      "Laundry Care Symbol Decoder",
      "Room Paint & Tile Area Calculator",
      "Screen Lightbox & Color Temperature Lamp",
      "Wi-Fi QR Code Matrix Generator",
    ],
  },
  {
    'name': "Social & Party Games", 'icon': Icons.groups, 'color': Color(0xFFEF4444),
    'apps': [
      "Animated Spin-the-Wheel Decision Maker",
      "Truth or Dare Card Deck",
      "Heads-Up / Charades Word Timer",
      "Pass-and-Play Spyfall / Mafia Role Dealer",
      "3D-Styled Multi-Dice Roller",
      "Team & Tournament Bracket Generator",
      "Would You Rather Card Deck",
      "Animated Coin Flip & Straw Draw",
      "Multi-Player Board Game Scoreboard",
      "Trivia Quiz Challenge",
    ],
  },
  {
    'name': "Classic Arcade & Puzzle Games", 'icon': Icons.sports_esports, 'color': Color(0xFF8B5CF6),
    'apps': [
      "2048",
      "Minesweeper",
      "Sudoku",
      "Neon Snake",
      "Brick Breaker",
      "Tic-Tac-Toe",
      "Connect Four",
      "Memory Card Flip Match",
      "Sliding 15-Puzzle",
      "Hangman",
    ],
  },
  {
    'name': "Utility & Security Suite", 'icon': Icons.security, 'color': Color(0xFF64748B),
    'apps': [
      "Custom QR Code Studio",
      "Cryptographic Password & PIN Generator",
      "Reaction & Tap Rhythm Meter",
      "Device Screen Resolution & DPI Inspector",
      "Precision Lap Stopwatch",
      "Event Countdown Flip-Clock",
      "Caesar/Vigen\u00e8re/Base64 Secret Encoder",
      "Download Time & Bandwidth Calculator",
      "Dead-Pixel & Multi-Touch Screen Tester",
      "Digital Tally & Crowd Counter",
    ],
  },
];

List<MiniApp> get allMiniApps => [
  for (final category in _categoryData)
    for (final name in category['apps'] as List<String>)
      MiniApp(
        name,
        category['name'] as String,
        category['icon'] as IconData,
        category['color'] as Color,
        'An offline ${name.toLowerCase()} tool with interactive controls and instant local results.',
      ),
];

List<String> get allCategories => _categoryData.map((e) => e['name'] as String).toList();

Color categoryColor(String name) => _categoryData.firstWhere((e) => e['name'] == name)['color'] as Color;
IconData categoryIcon(String name) => _categoryData.firstWhere((e) => e['name'] == name)['icon'] as IconData;
