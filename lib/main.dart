import 'package:flutter/material.dart';

void main() => runApp(const JyotirNovaApp());

const navy = Color(0xFF07152F);
const navy2 = Color(0xFF0D2144);
const gold = Color(0xFFD8AD55);
const cream = Color(0xFFF5EBD5);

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
          centerTitle: false,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: navy2,
          indicatorColor: gold.withOpacity(.18),
          labelTextStyle: WidgetStateProperty.all(
            const TextStyle(fontSize: 11, color: cream),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: navy2,
          labelStyle: const TextStyle(color: cream),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: gold.withOpacity(.35)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: gold.withOpacity(.25)),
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

  final pages = const [
    HomePage(),
    KundaliPage(),
    InsightsPage(),
    MatchPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: pages[index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.auto_awesome_outlined), selectedIcon: Icon(Icons.auto_awesome), label: 'Kundali'),
          NavigationDestination(icon: Icon(Icons.insights_outlined), selectedIcon: Icon(Icons.insights), label: 'Insights'),
          NavigationDestination(icon: Icon(Icons.favorite_outline), selectedIcon: Icon(Icons.favorite), label: 'Match'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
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
            border: Border.all(color: gold.withOpacity(.8)),
            gradient: const LinearGradient(colors: [Color(0xFF17345E), navy]),
          ),
          child: const Icon(Icons.blur_circular, color: gold, size: 29),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('JYOTIRNOVA',
              style: TextStyle(
                color: gold,
                fontSize: compact ? 17 : 21,
                fontWeight: FontWeight.w700,
                letterSpacing: 2.1,
              ),
            ),
            const Text('Ancient Wisdom. Cosmic Intelligence.',
              style: TextStyle(color: cream, fontSize: 9, letterSpacing: .35),
            ),
          ],
        ),
      ],
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      children: [
        const BrandHeader(),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF17345E), Color(0xFF09172F)],
            ),
            border: Border.all(color: gold.withOpacity(.45)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('YOUR COSMIC JOURNEY',
                style: TextStyle(color: gold, letterSpacing: 2, fontSize: 11)),
              const SizedBox(height: 12),
              const Text('Discover the\npatterns of your life.',
                style: TextStyle(color: cream, fontSize: 27, height: 1.2, fontWeight: FontWeight.w600)),
              const SizedBox(height: 10),
              Text('Explore your birth chart, planetary periods and traditional Vedic insights.',
                style: TextStyle(color: cream.withOpacity(.78), height: 1.5)),
              const SizedBox(height: 18),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: gold, foregroundColor: navy,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
                ),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const BirthDetailsPage())),
                icon: const Icon(Icons.auto_awesome),
                label: const Text('Create your Kundali'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const SectionTitle('Explore JyotirNova'),
        const SizedBox(height: 12),
        const FeatureTile(icon: Icons.public, title: 'Birth chart & Vargas',
          subtitle: 'D1–D60 divisional chart workspace'),
        const FeatureTile(icon: Icons.timeline, title: 'Dasha & transits',
          subtitle: 'Planetary periods and Gochar insights'),
        const FeatureTile(icon: Icons.auto_graph, title: 'KP astrology',
          subtitle: 'Nakshatra lords, sub-lords and significators'),
        const FeatureTile(icon: Icons.balance, title: 'Strength & analysis',
          subtitle: 'Shadbala, Bhava Bala and Ashtakavarga'),
        const FeatureTile(icon: Icons.favorite, title: 'Compatibility',
          subtitle: 'Traditional Ashtakoota matching'),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFF251F19),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: gold.withOpacity(.3)),
          ),
          child: const Text(
            'Prototype notice: chart previews and astrology sections are currently illustrative. '
            'Verified astronomical calculations and interpretation rules will be added in later development.',
            style: TextStyle(color: cream, fontSize: 12, height: 1.45),
          ),
        ),
      ],
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key});
  final String title;
  @override
  Widget build(BuildContext context) => Text(title,
    style: const TextStyle(color: cream, fontSize: 18, fontWeight: FontWeight.w600));
}

class FeatureTile extends StatelessWidget {
  const FeatureTile({super.key, required this.icon, required this.title, required this.subtitle});
  final IconData icon;
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: navy2,
      margin: const EdgeInsets.only(bottom: 9),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: gold.withOpacity(.16)),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: gold.withOpacity(.13),
          child: Icon(icon, color: gold),
        ),
        title: Text(title, style: const TextStyle(color: cream, fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle, style: TextStyle(color: cream.withOpacity(.65), fontSize: 12)),
        trailing: const Icon(Icons.chevron_right, color: gold),
      ),
    );
  }
}

class KundaliPage extends StatelessWidget {
  const KundaliPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const BrandHeader(compact: true),
      const SizedBox(height: 24),
      const SectionTitle('Kundali workspace'),
      const SizedBox(height: 8),
      const Text('Create a birth profile to begin exploring chart formats and divisional charts.',
        style: TextStyle(color: cream, height: 1.5)),
      const SizedBox(height: 16),
      FilledButton(
        style: FilledButton.styleFrom(backgroundColor: gold, foregroundColor: navy),
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const BirthDetailsPage())),
        child: const Text('Enter birth details'),
      ),
      const SizedBox(height: 18),
      const ChartPreview(),
      const SizedBox(height: 16),
      const SectionTitle('Divisional charts'),
      const SizedBox(height: 10),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final d in ['D1','D2','D3','D4','D5','D7','D9','D10','D12','D16','D20','D24','D27','D30','D40','D45','D60'])
          Chip(label: Text(d), backgroundColor: navy2, side: BorderSide(color: gold.withOpacity(.3))),
      ]),
      const SizedBox(height: 12),
      const Text('Chart calculations are not active in this prototype.',
        style: TextStyle(color: gold, fontSize: 12)),
    ],
  );
}

class ChartPreview extends StatelessWidget {
  const ChartPreview({super.key});
  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: 1,
    child: CustomPaint(
      painter: ChartPainter(),
      child: const Center(
        child: Text('RASHI\nCHART', textAlign: TextAlign.center,
          style: TextStyle(color: gold, fontWeight: FontWeight.w700, letterSpacing: 1.5)),
      ),
    ),
  );
}

class ChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = gold..style = PaintingStyle.stroke..strokeWidth = 1.5;
    final rect = Rect.fromLTWH(2, 2, size.width-4, size.height-4);
    canvas.drawRect(rect, p);
    canvas.drawLine(Offset(2,2), Offset(size.width-2,size.height-2), p);
    canvas.drawLine(Offset(size.width-2,2), Offset(2,size.height-2), p);
    canvas.drawLine(Offset(size.width/2,2), Offset(size.width-2,size.height/2), p);
    canvas.drawLine(Offset(size.width-2,size.height/2), Offset(size.width/2,size.height-2), p);
    canvas.drawLine(Offset(size.width/2,size.height-2), Offset(2,size.height/2), p);
    canvas.drawLine(Offset(2,size.height/2), Offset(size.width/2,2), p);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class BirthDetailsPage extends StatefulWidget {
  const BirthDetailsPage({super.key});
  @override
  State<BirthDetailsPage> createState() => _BirthDetailsPageState();
}

class _BirthDetailsPageState extends State<BirthDetailsPage> {
  final name = TextEditingController();
  final place = TextEditingController();
  final country = TextEditingController(text: 'India');
  DateTime? date;
  TimeOfDay? time;

  @override
  void dispose() {
    name.dispose(); place.dispose(); country.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Birth details')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Enter accurate birth information. Birth time and location are important for Ascendant, Vargas and KP calculations.',
          style: TextStyle(color: cream, height: 1.5)),
        const SizedBox(height: 18),
        TextField(controller: name, decoration: const InputDecoration(labelText: 'Profile name (optional)')),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () async {
            final d = await showDatePicker(context: context, firstDate: DateTime(1900), lastDate: DateTime.now(), initialDate: DateTime(2000));
            if (d != null) setState(() => date = d);
          },
          icon: const Icon(Icons.calendar_month, color: gold),
          label: Text(date == null ? 'Select birth date' : '${date!.day}/${date!.month}/${date!.year}'),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () async {
            final t = await showTimePicker(context: context, initialTime: const TimeOfDay(hour: 12, minute: 0));
            if (t != null) setState(() => time = t);
          },
          icon: const Icon(Icons.schedule, color: gold),
          label: Text(time == null ? 'Select birth time' : time!.format(context)),
        ),
        const SizedBox(height: 12),
        TextField(controller: place, decoration: const InputDecoration(labelText: 'Birth city / place')),
        const SizedBox(height: 12),
        TextField(controller: country, decoration: const InputDecoration(labelText: 'Country')),
        const SizedBox(height: 22),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: gold, foregroundColor: navy),
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Birth profile form preview only. Calculation engine will be added later.'))),
          child: const Text('Save birth profile (preview)'),
        ),
      ],
    ),
  );
}

class InsightsPage extends StatelessWidget {
  const InsightsPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: const [
      BrandHeader(compact: true),
      SizedBox(height: 24),
      SectionTitle('Astrology insights'),
      SizedBox(height: 12),
      FeatureTile(icon: Icons.calendar_today, title: 'Panchang', subtitle: 'Tithi, Vara, Nakshatra, Yoga and Karana'),
      FeatureTile(icon: Icons.stars, title: 'Yogas & Doshas', subtitle: 'Classical combinations with transparent criteria'),
      FeatureTile(icon: Icons.brightness_5, title: 'Shadbala', subtitle: 'Six strengths, totals and rupas'),
      FeatureTile(icon: Icons.track_changes, title: 'Vimshottari Dasha', subtitle: 'Mahadasha through Prana periods'),
      FeatureTile(icon: Icons.public, title: 'Gochar', subtitle: 'Planetary transits and house activation'),
      Text('These are planned modules; interpretations and calculations are not yet implemented.',
        style: TextStyle(color: gold, fontSize: 12)),
    ],
  );
}

class MatchPage extends StatelessWidget {
  const MatchPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: const [
      BrandHeader(compact: true),
      SizedBox(height: 24),
      SectionTitle('Kundali matching'),
      SizedBox(height: 8),
      Text('A future compatibility workspace for comparing two birth charts using traditional Ashtakoota methods.',
        style: TextStyle(color: cream, height: 1.5)),
      SizedBox(height: 18),
      FeatureTile(icon: Icons.favorite, title: 'Ashtakoota matching', subtitle: 'Eight factors and 36-point scoring'),
      FeatureTile(icon: Icons.people_outline, title: 'Two birth profiles', subtitle: 'Compare chart factors side by side'),
      FeatureTile(icon: Icons.menu_book, title: 'Detailed explanation', subtitle: 'Show criteria, strengths and limitations'),
    ],
  );
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: const [
      BrandHeader(compact: true),
      SizedBox(height: 24),
      SectionTitle('Your JyotirNova'),
      SizedBox(height: 12),
      FeatureTile(icon: Icons.person_outline, title: 'Guest profile', subtitle: 'Login is not required for this prototype'),
      FeatureTile(icon: Icons.language, title: 'Language', subtitle: 'English'),
      FeatureTile(icon: Icons.palette_outlined, title: 'Appearance', subtitle: 'Midnight blue and gold'),
      FeatureTile(icon: Icons.privacy_tip_outlined, title: 'Privacy & data', subtitle: 'Privacy controls will be added before launch'),
      FeatureTile(icon: Icons.info_outline, title: 'About JyotirNova', subtitle: 'Ancient Wisdom. Cosmic Intelligence.'),
    ],
  );
}
