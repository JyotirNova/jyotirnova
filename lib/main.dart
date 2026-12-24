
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
  String system = 'Vedic';
  String chart = 'D1 – Rashi';

  final List<String> divisionalCharts = [
    'D2 – Hora',
    'D3 – Drekkana',
    'D4 – Chaturthamsa',
    'D7 – Saptamsa',
    'D10 – Dasamsa',
    'D12 – Dwadasamsa',
    'D16 – Shodasamsa',
    'D20 – Vimsamsa',
    'D24 – Chaturvimsamsa',
    'D27 – Bhamsa',
    'D30 – Trimsamsa',
    'D40 – Khavedamsa',
    'D45 – Akshavedamsa',
    'D60 – Shashtiamsa',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const BrandHeader(compact: true),
        const SizedBox(height: 25),

        const SectionTitle('Your Kundali'),
        const SizedBox(height: 8),

        if (widget.profile == null) ...[
          const Text(
            'Create your birth profile to begin your horoscope journey.',
            style: TextStyle(color: cream),
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: widget.onCreate,
            child: const Text('Enter birth details'),
          ),
        ] else ...[
          ProfileCard(profile: widget.profile!),
          const SizedBox(height: 22),

          const SectionTitle('Astrology System'),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _systemButton('Vedic'),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _systemButton('KP'),
              ),
            ],
          ),

          const SizedBox(height: 24),
          const SectionTitle('Chart Selection'),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _chartButton('D1 – Rashi'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _chartButton('D9 – Navamsa'),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: navy2,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: gold.withOpacity(.6)),
            ),
            child: Column(
              children: [
                Text(
                  chart,
                  style: const TextStyle(
                    color: gold,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 14),

                Container(
                  height: 230,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: cream,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: CustomPaint(
                    painter: _ChartPlaceholderPainter(),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          'Your calculated ${system == 'Vedic' ? 'Vedic' : 'KP'} chart will appear here.',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: navy,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),
                const Text(
                  'Astronomical calculations are not connected yet.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: gold, fontSize: 11),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),
          const SectionTitle('Divisional Charts'),
          const SizedBox(height: 10),

          DropdownButtonFormField<String>(
            value: divisionalCharts.contains(chart) ? chart : null,
            dropdownColor: navy2,
            style: const TextStyle(color: cream),
            decoration: const InputDecoration(
              labelText: 'Select a divisional chart',
              prefixIcon: Icon(
                Icons.grid_view,
                color: gold,
              ),
            ),
            items: divisionalCharts.map((item) {
              return DropdownMenuItem(
                value: item,
                child: Text(item),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() => chart = value);
              }
            },
          ),

          const SizedBox(height: 25),
          const SectionTitle('Planetary Details'),
          const SizedBox(height: 10),

          const FeatureTile(
            icon: Icons.public,
            title: 'Planetary Positions',
            subtitle: 'Signs, degrees and house placements',
          ),
          const FeatureTile(
            icon: Icons.stars,
            title: 'Nakshatra Details',
            subtitle: 'Nakshatra lords and sub-lords',
          ),
          const FeatureTile(
            icon: Icons.account_tree_outlined,
            title: 'House Details',
            subtitle: 'House cusps and planetary ownership',
          ),
        ],
      ],
    );
  }

  Widget _systemButton(String value) {
    final selected = system == value;

    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: selected ? gold : navy2,
        foregroundColor: selected ? navy : cream,
        padding: const EdgeInsets.symmetric(vertical: 14),
        side: const BorderSide(color: gold),
      ),
      onPressed: () {
        setState(() {
          system = value;
          chart = 'D1 – Rashi';
        });
      },
      child: Text(
        value == 'Vedic' ? 'Vedic System' : 'KP System',
      ),
    );
  }

  Widget _chartButton(String value) {
    final selected = chart == value;

    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: selected ? gold : navy2,
        foregroundColor: selected ? navy : cream,
        side: const BorderSide(color: gold),
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      onPressed: () {
        setState(() => chart = value);
      },
      child: Text(value),
    );
  }
}

class _ChartPlaceholderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFB28A45)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final rect = Rect.fromLTWH(
      12,
      12,
      size.width - 24,
      size.height - 24,
    );

    canvas.drawRect(rect, paint);

    canvas.drawLine(
      rect.topLeft,
      rect.bottomRight,
      paint,
    );

    canvas.drawLine(
      rect.topRight,
      rect.bottomLeft,
      paint,
    );

    final center = Offset(size.width / 2, size.height / 2);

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
