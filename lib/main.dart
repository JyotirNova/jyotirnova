
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ============================================================
// JYOTIRNOVA - ANCIENT WISDOM. COSMIC INTELLIGENCE.
// Version 1.0.0
// ============================================================

const Color navy = Color(0xFF080F25);
const Color navy2 = Color(0xFF111D3A);
const Color navy3 = Color(0xFF1A294B);
const Color gold = Color(0xFFE5BD68);
const Color cream = Color(0xFFF5EBD5);
const Color muted = Color(0xFFB7C1D6);

// ============================================================
// MAIN
// ============================================================

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const JyotirNovaApp());
}

class JyotirNovaApp extends StatelessWidget {
  const JyotirNovaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JyotirNova',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: navy,
        colorScheme: const ColorScheme.dark(
          primary: gold,
          secondary: gold,
          surface: navy2,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: navy,
          foregroundColor: cream,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: navy3,
          labelStyle: const TextStyle(color: muted),
          hintStyle: const TextStyle(color: muted),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: gold.withAlpha(65)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: gold, width: 1.5),
          ),
        ),
      ),
      home: const MainShell(),
    );
  }
}

// ============================================================
// BIRTH PROFILE
// ============================================================

class BirthProfile {
  final String name;
  final String date;
  final String time;
  final String place;

  const BirthProfile({
    required this.name,
    required this.date,
    required this.time,
    required this.place,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'date': date,
        'time': time,
        'place': place,
      };

  factory BirthProfile.fromJson(Map<String, dynamic> json) {
    return BirthProfile(
      name: json['name']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      time: json['time']?.toString() ?? '',
      place: json['place']?.toString() ?? '',
    );
  }
}

// ============================================================
// MAIN NAVIGATION
// ============================================================

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int selectedIndex = 0;
  BirthProfile? profile;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('birth_profile');

    if (saved != null) {
      try {
        profile = BirthProfile.fromJson(jsonDecode(saved));
      } catch (_) {
        profile = null;
      }
    }

    if (mounted) {
      setState(() => loading = false);
    }
  }

  Future<void> saveProfile(BirthProfile newProfile) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      'birth_profile',
      jsonEncode(newProfile.toJson()),
    );

    if (!mounted) return;

    setState(() => profile = newProfile);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Birth profile saved successfully.')),
    );
  }

  Future<void> openBirthForm() async {
    final result = await Navigator.push<BirthProfile>(
      context,
      MaterialPageRoute(
        builder: (_) => BirthDetailsPage(
          existingProfile: profile,
        ),
      ),
    );

    if (result != null) {
      await saveProfile(result);
    }
  }

  void navigateTo(int index) {
    setState(() => selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: gold),
        ),
      );
    }

    final pages = [
      HomePage(
        profile: profile,
        onCreate: openBirthForm,
        onNavigate: navigateTo,
      ),
      KundaliPage(
        profile: profile,
        onCreate: openBirthForm,
      ),
      const InsightsPage(),
      const MatchPage(),
      ProfilePage(
        profile: profile,
        onCreate: openBirthForm,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: pages,
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: navigateTo,
        backgroundColor: navy2,
        indicatorColor: navy3,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: gold),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome, color: gold),
            label: 'Kundali',
          ),
          NavigationDestination(
            icon: Icon(Icons.lightbulb_outline),
            selectedIcon: Icon(Icons.lightbulb, color: gold),
            label: 'Insights',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_outline),
            selectedIcon: Icon(Icons.favorite, color: gold),
            label: 'Match',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: gold),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ============================================================
// BRAND HEADER
// ============================================================

class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Icon(Icons.auto_awesome, color: gold, size: 48),
        const SizedBox(height: 9),
        const Text(
          'JYOTIRNOVA',
          style: TextStyle(
            color: gold,
            fontSize: 25,
            fontWeight: FontWeight.bold,
            letterSpacing: 4,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'ANCIENT WISDOM. COSMIC INTELLIGENCE.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: muted,
            fontSize: 9,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }
}

// ============================================================
// REUSABLE COMPONENTS
// ============================================================

class SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;

  const SectionTitle({
    super.key,
    required this.title,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: cream,
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 5),
          Text(
            subtitle!,
            style: const TextStyle(color: muted, fontSize: 12),
          ),
        ],
      ],
    );
  }
}

class FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  const FeatureTile({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: navy2,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
        side: BorderSide(color: gold.withAlpha(45)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(13),
        leading: Icon(icon, color: gold, size: 30),
        title: Text(
          title,
          style: const TextStyle(
            color: cream,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            description,
            style: const TextStyle(color: muted, fontSize: 12),
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: gold,
          size: 15,
        ),
        onTap: onTap,
      ),
    );
  }
}

// ============================================================
// HOME PAGE
// ============================================================

class HomePage extends StatelessWidget {
  final BirthProfile? profile;
  final VoidCallback onCreate;
  final ValueChanged<int> onNavigate;

  const HomePage({
    super.key,
    required this.profile,
    required this.onCreate,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 15),
        const BrandHeader(),
        const SizedBox(height: 30),
        const Text(
          'Welcome to your cosmic journey',
          style: TextStyle(
            color: cream,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Explore Vedic astrology through JyotirNova.',
          style: TextStyle(color: muted),
        ),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(19),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [navy3, navy2],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: gold.withAlpha(90)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.account_circle_outlined,
                color: gold,
                size: 32,
              ),
              const SizedBox(height: 12),
              Text(
                profile == null
                    ? 'Begin your journey'
                    : 'Welcome, ${profile!.name}',
                style: const TextStyle(
                  color: cream,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                profile == null
                    ? 'Create your birth profile to get started.'
                    : '${profile!.date} • ${profile!.time}\n${profile!.place}',
                style: const TextStyle(color: muted, height: 1.6),
              ),
              const SizedBox(height: 17),
              ElevatedButton.icon(
                onPressed: onCreate,
                icon: const Icon(Icons.edit_calendar),
                label: Text(
                  profile == null
                      ? 'Create Birth Profile'
                      : 'Edit Birth Details',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: gold,
                  foregroundColor: navy,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const SectionTitle(
          title: 'Explore JyotirNova',
          subtitle: 'Your astrology tools in one place',
        ),
        const SizedBox(height: 12),
        FeatureTile(
          icon: Icons.auto_awesome,
          title: 'Vedic Kundali',
          description: 'Explore your birth chart and chart styles.',
          onTap: () => onNavigate(1),
        ),
        FeatureTile(
          icon: Icons.grid_view,
          title: 'Divisional Charts',
          description: 'Explore D1 to D60 chart selection.',
          onTap: () => onNavigate(1),
        ),
        FeatureTile(
          icon: Icons.favorite_outline,
          title: 'Compatibility',
          description: 'Explore relationship compatibility.',
          onTap: () => onNavigate(3),
        ),
        FeatureTile(
          icon: Icons.lightbulb_outline,
          title: 'Astrology Insights',
          description: 'Discover astrology learning and insights.',
          onTap: () => onNavigate(2),
        ),
        const SizedBox(height: 25),
        const Center(
          child: Text(
            'JyotirNova • Ancient Wisdom. Cosmic Intelligence.',
            textAlign: TextAlign.center,
            style: TextStyle(color: muted, fontSize: 10),
          ),
        ),
      ],
    );
  }
}

// ============================================================
// BIRTH DETAILS PAGE
// ============================================================

class BirthDetailsPage extends StatefulWidget {
  final BirthProfile? existingProfile;

  const BirthDetailsPage({
    super.key,
    this.existingProfile,
  });

  @override
  State<BirthDetailsPage> createState() => _BirthDetailsPageState();
}

class _BirthDetailsPageState extends State<BirthDetailsPage> {
  final nameController = TextEditingController();
  final placeController = TextEditingController();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  @override
  void initState() {
    super.initState();

    final existing = widget.existingProfile;

    if (existing != null) {
      nameController.text = existing.name;
      placeController.text = existing.place;

      try {
        selectedDate = DateTime.parse(existing.date);
      } catch (_) {}

      try {
        final parts = existing.time.split(':');
        selectedTime = TimeOfDay(
          hour: int.parse(parts[0]),
          minute: int.parse(parts[1]),
        );
      } catch (_) {}
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    placeController.dispose();
    super.dispose();
  }

  Future<void> chooseDate() async {
    final now = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime(2000, 1, 1),
      firstDate: DateTime(1900),
      lastDate: now,
      helpText: 'SELECT DATE OF BIRTH',
    );

    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  Future<void> chooseTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime:
          selectedTime ?? const TimeOfDay(hour: 12, minute: 0),
      helpText: 'SELECT TIME OF BIRTH',
    );

    if (picked != null) {
      setState(() => selectedTime = picked);
    }
  }

  String get formattedDate {
    if (selectedDate == null) return 'Select date of birth';

    final d = selectedDate!;
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];

    return '${d.day.toString().padLeft(2, '0')} '
        '${months[d.month - 1]} ${d.year}';
  }

  void save() {
    if (nameController.text.trim().isEmpty ||
        placeController.text.trim().isEmpty ||
        selectedDate == null ||
        selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete all birth details.'),
        ),
      );
      return;
    }

    final date =
        '${selectedDate!.year.toString().padLeft(4, '0')}-'
        '${selectedDate!.month.toString().padLeft(2, '0')}-'
        '${selectedDate!.day.toString().padLeft(2, '0')}';

    final time =
        '${selectedTime!.hour.toString().padLeft(2, '0')}:'
        '${selectedTime!.minute.toString().padLeft(2, '0')}';

    Navigator.pop(
      context,
      BirthProfile(
        name: nameController.text.trim(),
        date: date,
        time: time,
        place: placeController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Birth Details')),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          const Icon(Icons.auto_awesome, color: gold, size: 48),
          const SizedBox(height: 12),
          const Text(
            'Create your birth profile',
            style: TextStyle(
              color: cream,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Enter accurate birth information to prepare your astrology profile.',
            style: TextStyle(color: muted, height: 1.5),
          ),
          const SizedBox(height: 25),
          TextField(
            controller: nameController,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              labelText: 'Full Name',
              prefixIcon: Icon(Icons.person_outline),
            ),
          ),
          const SizedBox(height: 17),
          InkWell(
            onTap: chooseDate,
            child: InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Date of Birth',
                prefixIcon: Icon(Icons.calendar_month),
              ),
              child: Text(
                formattedDate,
                style: TextStyle(
                  color: selectedDate == null ? muted : cream,
                ),
              ),
            ),
          ),
          const SizedBox(height: 17),
          InkWell(
            onTap: chooseTime,
            child: InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Time of Birth',
                prefixIcon: Icon(Icons.access_time),
              ),
              child: Text(
                selectedTime == null
                    ? 'Select time of birth'
                    : selectedTime!.format(context),
                style: TextStyle(
                  color: selectedTime == null ? muted : cream,
                ),
              ),
            ),
          ),
          const SizedBox(height: 17),
          TextField(
            controller: placeController,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              labelText: 'Birth Place',
              hintText: 'Example: Hyderabad, India',
              prefixIcon: Icon(Icons.location_on_outlined),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Please enter the city and country of birth.',
            style: TextStyle(color: muted, fontSize: 11),
          ),
          const SizedBox(height: 30),
          SizedBox(
            height: 52,
            child: ElevatedButton.icon(
              onPressed: save,
              icon: const Icon(Icons.save_outlined),
              label: const Text(
                'Save Birth Details',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: gold,
                foregroundColor: navy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// KUNDALI PAGE
// ============================================================

class KundaliPage extends StatefulWidget {
  final BirthProfile? profile;
  final VoidCallback onCreate;

  const KundaliPage({
    super.key,
    required this.profile,
    required this.onCreate,
  });

  @override
  State<KundaliPage> createState() => _KundaliPageState();
}

class _KundaliPageState extends State<KundaliPage> {
  String system = 'Vedic';
  String chart = 'D1 - Rashi';

  final chartOptions = const [
    'D1 - Rashi',
    'D2 - Hora',
    'D3 - Drekkana',
    'D4 - Chaturthamsa',
    'D7 - Saptamsa',
    'D9 - Navamsa',
    'D10 - Dasamsa',
    'D12 - Dwadasamsa',
    'D16 - Shodasamsa',
    'D20 - Vimsamsa',
    'D24 - Chaturvimsamsa',
    'D27 - Bhamsa',
    'D30 - Trimsamsa',
    'D40 - Khavedamsa',
    'D45 - Akshavedamsa',
    'D60 - Shashtiamsa',
  ];

  @override
  Widget build(BuildContext context) {
    final profile = widget.profile;

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const BrandHeader(),
        const SizedBox(height: 25),
        const SectionTitle(
          title: 'Kundali Explorer',
          subtitle: 'Explore your Vedic astrology chart styles',
        ),
        const SizedBox(height: 20),
        if (profile == null)
          Card(
            color: navy2,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  const Icon(
                    Icons.person_add_alt_1,
                    color: gold,
                    size: 35,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Birth details required',
                    style: TextStyle(
                      color: cream,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Create your birth profile before exploring your chart.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: muted),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: widget.onCreate,
                    child: const Text('Add Birth Details'),
                  ),
                ],
              ),
            ),
          )
        else ...[
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: navy2,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: gold.withAlpha(60)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile.name,
                  style: const TextStyle(
                    color: gold,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  '${profile.date} • ${profile.time}',
                  style: const TextStyle(color: cream),
                ),
                const SizedBox(height: 5),
                Text(profile.place,
                    style: const TextStyle(color: muted)),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: widget.onCreate,
                    icon: const Icon(Icons.edit, size: 16),
                    label: const Text('Edit Details'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Astrology System',
            style: TextStyle(
              color: cream,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 9),
          DropdownButtonFormField<String>(
            initialValue: system,
            dropdownColor: navy2,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.tune),
            ),
            items: const [
              DropdownMenuItem(
                value: 'Vedic',
                child: Text('Vedic Astrology'),
              ),
              DropdownMenuItem(
                value: 'KP',
                child: Text('KP Astrology'),
              ),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() => system = value);
              }
            },
          ),
          const SizedBox(height: 18),
          const Text(
            'Divisional Chart',
            style: TextStyle(
              color: cream,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 9),
          DropdownButtonFormField<String>(
            initialValue: chart,
            isExpanded: true,
            dropdownColor: navy2,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.grid_view),
            ),
            items: chartOptions.map((item) {
              return DropdownMenuItem(
                value: item,
                child: Text(
                  item,
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() => chart = value);
              }
            },
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: navy2,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: gold.withAlpha(70)),
            ),
            child: Column(
              children: [
                Text(
                  '$chart Chart Preview',
                  style: const TextStyle(
                    color: gold,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 15),
                AspectRatio(
                  aspectRatio: 1,
                  child: CustomPaint(
                    painter: KundaliPainter(),
                    child: const Center(
                      child: Icon(
                        Icons.auto_awesome,
                        color: gold,
                        size: 32,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Visual chart template only. Planetary positions, '
                  'houses, ascendant and KP sub-lords are not yet calculated.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: muted,
                    fontSize: 11,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          OutlinedButton.icon(
            onPressed: () => showComingSoon(
              context,
              'Kundali calculations',
            ),
            icon: const Icon(Icons.calculate_outlined),
            label: const Text('Calculate Birth Chart'),
          ),
        ],
      ],
    );
  }
}

// ============================================================
// KUNDALI PAINTER - NORTH INDIAN STYLE TEMPLATE
// ============================================================

class KundaliPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      paint,
    );

    final center = Offset(size.width / 2, size.height / 2);

    final diamond = Path()
      ..moveTo(center.dx, 0)
      ..lineTo(size.width, center.dy)
      ..lineTo(center.dx, size.height)
      ..lineTo(0, center.dy)
      ..close();

    canvas.drawPath(diamond, paint);

    canvas.drawLine(
      const Offset(0, 0),
      Offset(size.width, size.height),
      paint,
    );

    canvas.drawLine(
      Offset(size.width, 0),
      Offset(0, size.height),
      paint,
    );

    final innerPaint = Paint()
      ..color = gold.withAlpha(100)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    canvas.drawLine(
      Offset(center.dx, 0),
      Offset(center.dx, size.height),
      innerPaint,
    );

    canvas.drawLine(
      Offset(0, center.dy),
      Offset(size.width, center.dy),
      innerPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ============================================================
// INSIGHTS PAGE
// ============================================================

class InsightsPage extends StatelessWidget {
  const InsightsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const BrandHeader(),
        const SizedBox(height: 30),
        const SectionTitle(
          title: 'Astrology Insights',
          subtitle: 'Learn the foundations of Vedic astrology',
        ),
        const SizedBox(height: 18),
        FeatureTile(
          icon: Icons.wb_sunny_outlined,
          title: 'Planets',
          description: 'Understand the nine Vedic planetary influences.',
          onTap: () => showComingSoon(context, 'Planets'),
        ),
        FeatureTile(
          icon: Icons.home_work_outlined,
          title: 'Houses',
          description: 'Learn about the twelve houses of a birth chart.',
          onTap: () => showComingSoon(context, 'Houses'),
        ),
        FeatureTile(
          icon: Icons.stars_outlined,
          title: 'Nakshatras',
          description: 'Explore the 27 lunar constellations.',
          onTap: () => showComingSoon(context, 'Nakshatras'),
        ),
        FeatureTile(
          icon: Icons.brightness_5_outlined,
          title: 'Dashas',
          description: 'Discover planetary period concepts.',
          onTap: () => showComingSoon(context, 'Dashas'),
        ),
        FeatureTile(
          icon: Icons.menu_book_outlined,
          title: 'Vedic Astrology Basics',
          description: 'Build your understanding step by step.',
          onTap: () => showComingSoon(context, 'Vedic Astrology Basics'),
        ),
      ],
    );
  }
}

// ============================================================
// MATCH PAGE
// ============================================================

class MatchPage extends StatelessWidget {
  const MatchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const BrandHeader(),
        const SizedBox(height: 30),
        const SectionTitle(
          title: 'Compatibility',
          subtitle: 'Explore traditional Vedic matching',
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: navy2,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: gold.withAlpha(70)),
          ),
          child: const Column(
            children: [
              Icon(Icons.favorite, color: gold, size: 50),
              SizedBox(height: 15),
              Text(
                'Kundali Matching',
                style: TextStyle(
                  color: cream,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'A compatibility module for comparing two birth profiles '
                'will be developed here.',
                textAlign: TextAlign.center,
                style: TextStyle(color: muted, height: 1.6),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        FeatureTile(
          icon: Icons.favorite_border,
          title: 'Guna Milan',
          description: 'Traditional Ashtakoota matching.',
          onTap: () => showComingSoon(context, 'Guna Milan'),
        ),
        FeatureTile(
          icon: Icons.people_outline,
          title: 'Partner Profiles',
          description: 'Prepare profiles for compatibility analysis.',
          onTap: () => showComingSoon(context, 'Partner Profiles'),
        ),
      ],
    );
  }
}

// ============================================================
// PROFILE PAGE
// ============================================================

class ProfilePage extends StatelessWidget {
  final BirthProfile? profile;
  final VoidCallback onCreate;

  const ProfilePage({
    super.key,
    required this.profile,
    required this.onCreate,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const BrandHeader(),
        const SizedBox(height: 30),
        const SectionTitle(
          title: 'My Profile',
          subtitle: 'Manage your JyotirNova birth information',
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: navy2,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: gold.withAlpha(70)),
          ),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 34,
                backgroundColor: navy3,
                child: Icon(Icons.person, color: gold, size: 38),
              ),
              const SizedBox(height: 15),
              Text(
                profile?.name ?? 'No profile created',
                style: const TextStyle(
                  color: cream,
                  fontWeight: FontWeight.bold,
                  fontSize: 19,
                ),
              ),
              const SizedBox(height: 12),
              if (profile != null) ...[
                profileRow('Date of Birth', profile!.date),
                profileRow('Time of Birth', profile!.time),
                profileRow('Birth Place', profile!.place),
              ] else
                const Text(
                  'Add your birth details to get started.',
                  style: TextStyle(color: muted),
                ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: onCreate,
                  icon: const Icon(Icons.edit),
                  label: Text(
                    profile == null ? 'Create Profile' : 'Edit Profile',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: gold,
                    foregroundColor: navy,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const SectionTitle(title: 'Application'),
        const SizedBox(height: 10),
        const ListTile(
          leading: Icon(Icons.auto_awesome, color: gold),
          title: Text('JyotirNova'),
          subtitle: Text('Ancient Wisdom. Cosmic Intelligence.'),
        ),
        const ListTile(
          leading: Icon(Icons.info_outline, color: gold),
          title: Text('Version'),
          subtitle: Text('1.0.0'),
        ),
      ],
    );
  }

  Widget profileRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(color: muted)),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(color: cream),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// COMING SOON NOTIFICATIONS
// ============================================================

void showComingSoon(BuildContext context, String feature) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: navy3,
      behavior: SnackBarBehavior.floating,
      content: Row(
        children: [
          const Icon(Icons.auto_awesome, color: gold),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              '$feature is coming soon to JyotirNova!',
              style: const TextStyle(color: cream),
            ),
          ),
        ],
      ),
    ),
  );
}
