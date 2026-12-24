
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const JyotirNovaApp());
}

const navy = Color(0xFF07152F);
const navy2 = Color(0xFF0D2144);
const gold = Color(0xFFD8AD55);
const cream = Color(0xFFF5EBD5);

class BirthProfile {
  final String name;
  final DateTime date;
  final int hour;
  final int minute;
  final String place;
  final String country;

  const BirthProfile({
    required this.name,
    required this.date,
    required this.hour,
    required this.minute,
    required this.place,
    required this.country,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'date': date.toIso8601String(),
    'hour': hour,
    'minute': minute,
    'place': place,
    'country': country,
  };

  factory BirthProfile.fromJson(Map<String, dynamic> json) {
    return BirthProfile(
      name: json['name'] ?? '',
      date: DateTime.parse(json['date']),
      hour: json['hour'],
      minute: json['minute'],
      place: json['place'],
      country: json['country'],
    );
  }

  String get birthTime =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  String get birthDate =>
      '${date.day}/${date.month}/${date.year}';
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
        scaffoldBackgroundColor: navy,
        colorScheme: ColorScheme.fromSeed(
          seedColor: gold,
          brightness: Brightness.dark,
          surface: navy2,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: navy,
          foregroundColor: cream,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: navy2,
          labelStyle: const TextStyle(color: cream),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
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
  int index = 0;
  BirthProfile? profile;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString('jyotirnova_birth_profile');

      if (saved != null) {
        profile = BirthProfile.fromJson(
          jsonDecode(saved) as Map<String, dynamic>,
        );
      }
    } catch (e) {
      debugPrint('Could not load birth profile: $e');
    }

    if (mounted) {
      setState(() => loading = false);
    }
  }

  Future<void> saveProfile(BirthProfile newProfile) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      'jyotirnova_birth_profile',
      jsonEncode(newProfile.toJson()),
    );

    if (mounted) {
      setState(() => profile = newProfile);
    }
  }

  Future<void> openBirthForm() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BirthDetailsPage(
          initialProfile: profile,
          onSave: saveProfile,
        ),
      ),
    );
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
      HomePage(profile: profile, onCreate: openBirthForm),
      KundaliPage(profile: profile, onCreate: openBirthForm),
      const InsightsPage(),
      const MatchPage(),
      ProfilePage(profile: profile, onEdit: openBirthForm),
    ];

    return Scaffold(
      body: SafeArea(child: pages[index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome),
            label: 'Kundali',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights),
            label: 'Insights',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_outline),
            selectedIcon: Icon(Icons.favorite),
            label: 'Match',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: compact ? 42 : 50,
          height: compact ? 42 : 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: gold),
            gradient: const LinearGradient(
              colors: [Color(0xFF17345E), navy],
            ),
          ),
          child: const Icon(
            Icons.blur_circular,
            color: gold,
            size: 29,
          ),
        ),
        const SizedBox(width: 12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'JYOTIRNOVA',
              style: TextStyle(
                color: gold,
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: 2,
              ),
            ),
            Text(
              'Ancient Wisdom. Cosmic Intelligence.',
              style: TextStyle(color: cream, fontSize: 9),
            ),
          ],
        ),
      ],
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: cream,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class FeatureTile extends StatelessWidget {
  const FeatureTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: navy2,
      margin: const EdgeInsets.only(bottom: 9),
      child: ListTile(
        leading: Icon(icon, color: gold),
        title: Text(
          title,
          style: const TextStyle(color: cream),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: cream),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.profile,
    required this.onCreate,
  });

  final BirthProfile? profile;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const BrandHeader(),
        const SizedBox(height: 26),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              colors: [Color(0xFF17345E), Color(0xFF09172F)],
            ),
            border: Border.all(color: gold),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'YOUR COSMIC JOURNEY',
                style: TextStyle(color: gold, letterSpacing: 2),
              ),
              const SizedBox(height: 14),
              const Text(
                'Discover the patterns of your life.',
                style: TextStyle(
                  color: cream,
                  fontSize: 27,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                profile == null
                    ? 'Begin by creating your birth profile.'
                    : 'Welcome, ${profile!.name.isEmpty ? 'Explorer' : profile!.name}. Your birth profile is saved.',
                style: const TextStyle(color: cream, height: 1.5),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: gold,
                  foregroundColor: navy,
                ),
                onPressed: onCreate,
                icon: const Icon(Icons.auto_awesome),
                label: Text(
                  profile == null ? 'Create your Kundali' : 'Edit birth profile',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const SectionTitle('Explore JyotirNova'),
        const SizedBox(height: 12),
        const FeatureTile(
          icon: Icons.public,
          title: 'Birth chart & Vargas',
          subtitle: 'D1–D60 divisional chart workspace',
        ),
        const FeatureTile(
          icon: Icons.timeline,
          title: 'Dasha & transits',
          subtitle: 'Planetary periods and Gochar insights',
        ),
        const FeatureTile(
          icon: Icons.auto_graph,
          title: 'KP astrology',
          subtitle: 'Nakshatra lords and sub-lords',
        ),
        const FeatureTile(
          icon: Icons.favorite,
          title: 'Compatibility',
          subtitle: 'Traditional Ashtakoota matching',
        ),
        const SizedBox(height: 12),
        const Text(
          'Astrological calculations are not yet active. They will be introduced in a later development phase.',
          style: TextStyle(color: gold, fontSize: 12),
        ),
      ],
    );
  }
}

class KundaliPage extends StatelessWidget {
  const KundaliPage({
    super.key,
    required this.profile,
    required this.onCreate,
  });

  final BirthProfile? profile;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const BrandHeader(compact: true),
        const SizedBox(height: 25),
        const SectionTitle('Kundali workspace'),
        const SizedBox(height: 14),
        if (profile == null)
          const Text(
            'No birth profile has been created yet.',
            style: TextStyle(color: cream),
          )
        else ...[
          const Text(
            'Saved birth profile',
            style: TextStyle(color: gold),
          ),
          const SizedBox(height: 12),
          ProfileCard(profile: profile!),
        ],
        const SizedBox(height: 18),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: gold,
            foregroundColor: navy,
          ),
          onPressed: onCreate,
          child: Text(
            profile == null ? 'Enter birth details' : 'Edit birth details',
          ),
        ),
        const SizedBox(height: 25),
        const SectionTitle('Divisional charts'),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final d in [
              'D1', 'D2', 'D3', 'D4', 'D7', 'D9',
              'D10', 'D12', 'D16', 'D20', 'D24',
              'D27', 'D30', 'D40', 'D45', 'D60'
            ])
              Chip(
                label: Text(d),
                backgroundColor: navy2,
                side: const BorderSide(color: gold),
              ),
          ],
        ),
        const SizedBox(height: 14),
        const Text(
          'Chart calculations will be connected in the astrology engine phase.',
          style: TextStyle(color: gold, fontSize: 12),
        ),
      ],
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.profile});

  final BirthProfile profile;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: navy2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: gold.withOpacity(.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            profile.name.isEmpty ? 'Birth profile' : profile.name,
            style: const TextStyle(
              color: gold,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          detail('Date of birth', profile.birthDate),
          detail('Birth time', profile.birthTime),
          detail('Birth place', profile.place),
          detail('Country', profile.country),
        ],
      ),
    );
  }

  Widget detail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 115,
            child: Text(
              label,
              style: const TextStyle(color: gold, fontSize: 12),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: cream),
            ),
          ),
        ],
      ),
    );
  }
}

class BirthDetailsPage extends StatefulWidget {
  const BirthDetailsPage({
    super.key,
    this.initialProfile,
    required this.onSave,
  });

  final BirthProfile? initialProfile;
  final Future<void> Function(BirthProfile) onSave;

  @override
  State<BirthDetailsPage> createState() => _BirthDetailsPageState();
}

class _BirthDetailsPageState extends State<BirthDetailsPage> {
  final formKey = GlobalKey<FormState>();
  late final TextEditingController name;
  late final TextEditingController place;
  late final TextEditingController country;

  DateTime? date;
  TimeOfDay? time;
  bool saving = false;

  @override
  void initState() {
    super.initState();

    final p = widget.initialProfile;

    name = TextEditingController(text: p?.name ?? '');
    place = TextEditingController(text: p?.place ?? '');
    country = TextEditingController(text: p?.country ?? 'India');

    date = p?.date;

    if (p != null) {
      time = TimeOfDay(hour: p.hour, minute: p.minute);
    }
  }

  @override
  void dispose() {
    name.dispose();
    place.dispose();
    country.dispose();
    super.dispose();
  }

  Future<void> chooseDate() async {
    final selected = await showDatePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      initialDate: date ?? DateTime(2000),
    );

    if (selected != null) {
      setState(() => date = selected);
    }
  }

  Future<void> chooseTime() async {
    final selected = await showTimePicker(
      context: context,
      initialTime: time ?? const TimeOfDay(hour: 12, minute: 0),
    );

    if (selected != null) {
      setState(() => time = selected);
    }
  }

  Future<void> saveBirthProfile() async {
    if (!formKey.currentState!.validate()) return;

    if (date == null || time == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select both birth date and birth time.'),
        ),
      );
      return;
    }

    setState(() => saving = true);

    try {
      final profile = BirthProfile(
        name: name.text.trim(),
        date: date!,
        hour: time!.hour,
        minute: time!.minute,
        place: place.text.trim(),
        country: country.text.trim(),
      );

      await widget.onSave(profile);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Birth profile saved successfully!'),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      setState(() => saving = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save profile: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Birth details')),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Enter accurate birth information. Birth time and location are important for future astrology calculations.',
              style: TextStyle(color: cream, height: 1.5),
            ),
            const SizedBox(height: 22),
            TextFormField(
              controller: name,
              style: const TextStyle(color: cream),
              decoration: const InputDecoration(
                labelText: 'Profile name (optional)',
              ),
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: chooseDate,
              icon: const Icon(Icons.calendar_month, color: gold),
              label: Text(
                date == null ? 'Select birth date' :
                '${date!.day}/${date!.month}/${date!.year}',
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: chooseTime,
              icon: const Icon(Icons.schedule, color: gold),
              label: Text(
                time == null ? 'Select birth time' : time!.format(context),
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: place,
              style: const TextStyle(color: cream),
              decoration: const InputDecoration(
                labelText: 'Birth city / place',
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty
                      ? 'Please enter your birth place'
                      : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: country,
              style: const TextStyle(color: cream),
              decoration: const InputDecoration(labelText: 'Country'),
              validator: (value) =>
                  value == null || value.trim().isEmpty
                      ? 'Please enter your country'
                      : null,
            ),
            const SizedBox(height: 26),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: gold,
                foregroundColor: navy,
                padding: const EdgeInsets.all(15),
              ),
              onPressed: saving ? null : saveBirthProfile,
              icon: const Icon(Icons.save),
              label: Text(
                saving ? 'Saving...' : 'Save birth profile',
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Your birth profile is stored locally on this device. Cloud backup and account synchronisation will be added later.',
              style: TextStyle(color: gold, fontSize: 12, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}

class InsightsPage extends StatelessWidget {
  const InsightsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        BrandHeader(compact: true),
        SizedBox(height: 24),
        SectionTitle('Astrology insights'),
        SizedBox(height: 14),
        FeatureTile(
          icon: Icons.calendar_today,
          title: 'Panchang',
          subtitle: 'Tithi, Vara, Nakshatra, Yoga and Karana',
        ),
        FeatureTile(
          icon: Icons.stars,
          title: 'Yogas & Doshas',
          subtitle: 'Classical combinations',
        ),
        FeatureTile(
          icon: Icons.brightness_5,
          title: 'Shadbala',
          subtitle: 'Planetary strengths and totals',
        ),
        FeatureTile(
          icon: Icons.track_changes,
          title: 'Vimshottari Dasha',
          subtitle: 'Planetary periods',
        ),
        FeatureTile(
          icon: Icons.public,
          title: 'Gochar',
          subtitle: 'Planetary transits',
        ),
        Text(
          'Calculations and interpretations are planned for a later phase.',
          style: TextStyle(color: gold, fontSize: 12),
        ),
      ],
    );
  }
}

class MatchPage extends StatelessWidget {
  const MatchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        BrandHeader(compact: true),
        SizedBox(height: 24),
        SectionTitle('Kundali matching'),
        SizedBox(height: 12),
        Text(
          'A compatibility workspace for comparing two birth charts using traditional Ashtakoota methods.',
          style: TextStyle(color: cream, height: 1.5),
        ),
        SizedBox(height: 18),
        FeatureTile(
          icon: Icons.favorite,
          title: 'Ashtakoota matching',
          subtitle: 'Eight factors and 36-point scoring',
        ),
        FeatureTile(
          icon: Icons.people_outline,
          title: 'Two birth profiles',
          subtitle: 'Compare chart factors side by side',
        ),
        FeatureTile(
          icon: Icons.menu_book,
          title: 'Detailed explanation',
          subtitle: 'Traditional matching criteria',
        ),
      ],
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.profile,
    required this.onEdit,
  });

  final BirthProfile? profile;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const BrandHeader(compact: true),
        const SizedBox(height: 24),
        const SectionTitle('Your JyotirNova'),
        const SizedBox(height: 14),
        if (profile == null)
          const Text(
            'No birth profile saved yet.',
            style: TextStyle(color: cream),
          )
        else
          ProfileCard(profile: profile!),
        const SizedBox(height: 15),
        OutlinedButton.icon(
          onPressed: onEdit,
          icon: const Icon(Icons.edit, color: gold),
          label: Text(
            profile == null ? 'Create birth profile' : 'Edit birth profile',
          ),
        ),
        const SizedBox(height: 20),
        const FeatureTile(
          icon: Icons.language,
          title: 'Language',
          subtitle: 'English',
        ),
        const FeatureTile(
          icon: Icons.palette_outlined,
          title: 'Appearance',
          subtitle: 'Midnight blue and gold',
        ),
        const FeatureTile(
          icon: Icons.privacy_tip_outlined,
          title: 'Privacy & data',
          subtitle: 'Local birth profile storage',
        ),
        const FeatureTile(
          icon: Icons.info_outline,
          title: 'About JyotirNova',
          subtitle: 'Ancient Wisdom. Cosmic Intelligence.',
        ),
      ],
    );
  }
}
