import 'package:flutter/material.dart';

class EnergyTab extends StatelessWidget {
  const EnergyTab({super.key});

  @override
  Widget build(BuildContext context) {
    const chartData = [22.0, 30.0, 26.0, 38.0, 32.0, 45.0, 34.0];
    const labels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      children: [
        Container(
          height: 230,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.035),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Energy usage',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1E2930),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                '32.6 kWh this week',
                style: TextStyle(
                  color: Color(0xFF9AA2AB),
                  fontSize: 12,
                ),
              ),
              const Spacer(),
              SizedBox(
                height: 145,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: List.generate(chartData.length, (index) {
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              height: chartData[index],
                              decoration: BoxDecoration(
                                color: index == 5
                                    ? const Color(0xFF4AA7A8)
                                    : const Color(0xFFDDEAE9),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              labels[index],
                              style: const TextStyle(
                                color: Color(0xFF9AA2AB),
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        const Row(
          children: [
            Expanded(
              child: _SummaryCard(
                label: 'This month',
                value: '126 kWh',
                trend: '-8%',
                positive: true,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _SummaryCard(
                label: 'Estimated cost',
                value: '\$18.42',
                trend: '-\$1.50',
                positive: true,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.label,
    required this.value,
    required this.trend,
    required this.positive,
  });

  final String label;
  final String value;
  final String trend;
  final bool positive;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 118,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF9AA2AB),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF1E2930),
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            trend,
            style: TextStyle(
              color: positive
                  ? const Color(0xFF5AAE75)
                  : const Color(0xFFEE7D77),
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
