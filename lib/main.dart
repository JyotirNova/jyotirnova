
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const Color navy = Color(0xFF080F25);
const Color navy2 = Color(0xFF111D3A);
const Color gold = Color(0xFFE5BD68);
const Color cream = Color(0xFFF5EBD5);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const JyotirNovaApp());
}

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
      name: json['name'] ?? '',
      date: json['date'] ?? '',
      time: json['time'] ?? '',
      place: json['place'] ?? '',
    );
  }
}

class JyotirNovaApp extends StatelessWidget {
  const JyotirNovaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JyotirNova',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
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
          fillColor: navy2,
          labelStyle: const TextStyle(color: gold),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: gold),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: gold.withValues(alpha: 0.4)),
          ),
        ),
      ),
      home: const MainShell(),
    );
  }
}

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

    if (mounted) {
      setState(() => profile = newProfile);
    }
  }

  Future<void> openBirthForm() async {
    final result = await Navigator.push<BirthProfile>(
      context,
      MaterialPageRoute(
        builder: (_) => BirthDetailsPage(existingProfile: profile),
      ),
    );

    if (result != null) {
      await saveProfile(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: gold)),
      );
    }

    final pages = [
      HomePage(profile: profile, onCreate: openBirthForm),
      KundaliPage(profile: profile, onCreate: openBirthForm),
      const InsightsPage(),
      const MatchPage(),
      ProfilePage(profile: profile, onCreate: openBirthForm),
    ];

    return Scaffold(
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: NavigationBar(
        backgroundColor: navy2,
        indicatorColor: gold.withValues(alpha: 0.18),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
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
            label: 'Insights',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_outline),
            label: 'Match',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Icon(Icons.brightness_7, color: gold, size: 42),
        const SizedBox(height: 8),
        const Text(
          'JYOTIRNOVA',
          style: TextStyle(
            color: gold,
            fontSize: 25,
            fontWeight: FontWeight.bold,
            letterSpacing: 4,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Ancient Wisdom. Cosmic Intelligence.',
          style: TextStyle(
            color: cream.withValues(alpha: 0.75),
            fontSize: 12,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: gold,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  final BirthProfile? profile;
  final VoidCallback onCreate;

  const ProfileCard({
    super.key,
    required this.profile,
    required this.onCreate,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: navy2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: gold.withValues(alpha: 0.35)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: profile == null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionTitle('Your Birth Profile'),
                  const SizedBox(height: 12),
                  const Text('Add your birth details to begin.'),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: onCreate,
                    child: const Text('Create Birth Profile'),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionTitle('Your Birth Profile'),
                  const SizedBox(height: 12),
                  Text('Name: ${profile!.name}'),
                  Text('Date: ${profile!.date}'),
                  Text('Time: ${profile!.time}'),
                  Text('Place: ${profile!.place}'),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: onCreate,
                    child: const Text('Edit Details'),
                  ),
                ],
              ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final BirthProfile? profile;
  final VoidCallback onCreate;

  const HomePage({
    super.key,
    required this.profile,
    required this.onCreate,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 18),
        const BrandHeader(),
        const SizedBox(height: 32),
        const Text(
          'Welcome to your cosmic journey',
          textAlign: TextAlign.center,
          style: TextStyle(color: cream, fontSize: 21),
        ),
        const SizedBox(height: 24),
        ProfileCard(profile: profile, onCreate: onCreate),
        const SizedBox(height: 24),
        const SectionTitle('Explore JyotirNova'),
        const SizedBox(height: 14),
        const FeatureTile(
          icon: Icons.auto_awesome,
          title: 'Vedic Kundali',
          subtitle: 'Explore your birth chart',
        ),
        const FeatureTile(
          icon: Icons.stars,
          title: 'Divisional Charts',
          subtitle: 'Discover traditional Vedic chart types',
        ),
        const FeatureTile(
          icon: Icons.favorite,
          title: 'Compatibility',
          subtitle: 'Explore relationship compatibility',
        ),
      ],
    );
  }
}

class FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: navy2,
      child: ListTile(
        leading: Icon(icon, color: gold, size: 30),
        title: Text(title, style: const TextStyle(color: cream)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, color: gold, size: 16),
      ),
    );
  }
}

class KundaliPage extends StatefulWidget {
  const KundaliPage({
    super.key,
    required this.profile,
    required this.onCreate,
  });

  final BirthProfile? profile;
  final VoidCallback onCreate;

  @override
  State<KundaliPage> createState() => _KundaliPageState();
}

class _KundaliPageState extends State<KundaliPage> {
  String chartType = 'D1 - Rasi';
  String system = 'Vedic';

  final List<String> charts = [
    'D1 - Rasi',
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
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const BrandHeader(),
        const SizedBox(height: 28),
        const SectionTitle('Your Kundali'),
        const SizedBox(height: 14),
        if (widget.profile == null)
          ProfileCard(
            profile: widget.profile,
            onCreate: widget.onCreate,
          )
        else ...[
          Text(
            'Birth chart for ${widget.profile!.name}',
            style: const TextStyle(color: cream, fontSize: 16),
          ),
          const SizedBox(height: 18),
          DropdownButtonFormField<String>(
            value: system,
            decoration: const InputDecoration(labelText: 'Astrology System'),
            items: const [
              DropdownMenuItem(value: 'Vedic', child: Text('Vedic Astrology')),
              DropdownMenuItem(value: 'KP', child: Text('KP Astrology')),
            ],
            onChanged: (value) {
              if (value != null) setState(() => system = value);
            },
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            value: chartType,
            decoration: const InputDecoration(labelText: 'Select Chart'),
            items: charts.map((chart) {
              return DropdownMenuItem(
                value: chart,
                child: Text(chart),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) setState(() => chartType = value);
            },
          ),
          const SizedBox(height: 22),
          Container(
            height: 300,
            decoration: BoxDecoration(
              color: cream,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: gold, width: 2),
            ),
            child: CustomPaint(
              painter: KundaliPainter(),
              child: Center(
                child: Text(
                  chartType.startsWith('D9')
                      ? 'NAVAMSA D9'
                      : chartType.startsWith('D1')
                          ? 'RASI D1'
                          : chartType.split(' - ').first.toUpperCase(),
                  style: const TextStyle(
                    color: navy,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '$system system • $chartType',
            textAlign: TextAlign.center,
            style: const TextStyle(color: gold),
          ),
          const SizedBox(height: 12),
          const Text(
            'Chart layout preview only. Planetary positions and astrological calculations will be added after integrating the calculation engine.',
            textAlign: TextAlign.center,
            style: TextStyle(color: cream, fontSize: 12),
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: widget.onCreate,
            icon: const Icon(Icons.edit),
            label: const Text('Edit Birth Details'),
          ),
        ],
      ],
    );
  }
}

class KundaliPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = navy
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final rect = Rect.fromLTWH(10, 10, size.width - 20, size.height - 20);
    canvas.drawRect(rect, paint);

    final center = Offset(size.width / 2, size.height / 2);

    canvas.drawLine(
      Offset(rect.left, rect.top),
      Offset(rect.right, rect.bottom),
      paint,
    );
    canvas.drawLine(
      Offset(rect.right, rect.top),
      Offset(rect.left, rect.bottom),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx, rect.top),
      Offset(center.dx, rect.bottom),
      paint,
    );
    canvas.drawLine(
      Offset(rect.left, center.dy),
      Offset(rect.right, center.dy),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class BirthDetailsPage extends StatefulWidget {
  final BirthProfile? existingProfile;

  const BirthDetailsPage({super.key, this.existingProfile});

  @override
  State<BirthDetailsPage> createState() => _BirthDetailsPageState();
}

class _BirthDetailsPageState extends State<BirthDetailsPage> {
  late final TextEditingController nameController;
  late final TextEditingController placeController;
  late final TextEditingController dateController;
  late final TextEditingController timeController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(
      text: widget.existingProfile?.name ?? '',
    );
    placeController = TextEditingController(
      text: widget.existingProfile?.place ?? '',
    );
    dateController = TextEditingController(
      text: widget.existingProfile?.date ?? '',
    );
    timeController = TextEditingController(
      text: widget.existingProfile?.time ?? '',
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    placeController.dispose();
    dateController.dispose();
    timeController.dispose();
    super.dispose();
  }

  Future<void> chooseDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      dateController.text =
          '${picked.day.toString().padLeft(2, '0')}/'
          '${picked.month.toString().padLeft(2, '0')}/'
          '${picked.year}';
    }
  }

  Future<void> chooseTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      timeController.text = picked.format(context);
    }
  }

  void save() {
    if (nameController.text.trim().isEmpty ||
        dateController.text.trim().isEmpty ||
        timeController.text.trim().isEmpty ||
        placeController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please complete all birth details.')),
      );
      return;
    }

    Navigator.pop(
      context,
      BirthProfile(
        name: nameController.text.trim(),
        date: dateController.text.trim(),
        time: timeController.text.trim(),
        place: placeController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Birth Details')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const BrandHeader(),
          const SizedBox(height: 28),
          TextField(
            controller: nameController,
            decoration: const InputDecoration(labelText: 'Full Name'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: dateController,
            readOnly: true,
            onTap: chooseDate,
            decoration: const InputDecoration(
              labelText: 'Date of Birth',
              suffixIcon: Icon(Icons.calendar_today, color: gold),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: timeController,
            readOnly: true,
            onTap: chooseTime,
            decoration: const InputDecoration(
              labelText: 'Time of Birth',
              suffixIcon: Icon(Icons.access_time, color: gold),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: placeController,
            decoration: const InputDecoration(
              labelText: 'Place of Birth (City, Country)',
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: save,
            style: ElevatedButton.styleFrom(
              backgroundColor: gold,
              foregroundColor: navy,
              padding: const EdgeInsets.all(16),
            ),
            child: const Text(
              'Save Birth Details',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

class InsightsPage extends StatelessWidget {
  const InsightsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      icon: Icons.lightbulb_outline,
      title: 'Cosmic Insights',
      subtitle: 'Your personalised astrological insights will appear here.',
    );
  }
}

class MatchPage extends StatelessWidget {
  const MatchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(
      icon: Icons.favorite_outline,
      title: 'Compatibility',
      subtitle: 'Explore relationship compatibility and Kundali matching.',
    );
  }
}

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
        const SectionTitle('My Profile'),
        const SizedBox(height: 16),
        ProfileCard(profile: profile, onCreate: onCreate),
      ],
    );
  }
}

class SimplePage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const SimplePage({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const BrandHeader(),
            const SizedBox(height: 40),
            Icon(icon, color: gold, size: 58),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                color: gold,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: cream),
            ),
          ],
        ),
      ),
    );
  }
}
