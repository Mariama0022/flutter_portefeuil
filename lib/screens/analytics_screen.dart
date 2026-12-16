import 'dart:math';
import 'package:flutter/material.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  // Fonction simple pour créer une des 3 cartes colorées en haut
  Widget buildStatCard({
    required String title,
    required String amount,
    required String percent,
    required List<Color> colors,
    required Color titleColor,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: colors.last.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: titleColor,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              amount,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              percent,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fonction simple pour créer une barre du graphique INCOME
  Widget buildBar(String month, double fillHeight) {
    return Column(
      children: [
        Container(
          width: 38,
          height: 130,
          alignment: Alignment.bottomCenter,
          decoration: BoxDecoration(
            color: const Color(0xFFEAF0F7),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Container(
            width: 38,
            height: fillHeight,
            decoration: const BoxDecoration(
              color: Color(0xFFF028B6),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(14),
                topRight: Radius.circular(14),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          month,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF4A5568),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // Fonction simple pour créer une ligne de légende sous le cercle
  Widget buildLegendItem(Color color, String label, String percent) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          CircleAvatar(radius: 5, backgroundColor: color),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A202C),
              ),
            ),
          ),
          Text(
            percent,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // Petit bouton "VIEW DETAILS" réutilisable
  Widget buildDetailsButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: const Text(
        'VIEW DETAILS',
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: Color(0xFF718096),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        // 1. EN-TÊTE
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          decoration: const BoxDecoration(
            color: Color(0xFFF1F8FF),
            border: Border(bottom: BorderSide(color: Colors.white, width: 2)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Analytics',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A202C),
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Your financial overview',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // 2. LES 3 CARTES DE RÉSUMÉ (INCOME / EXPENSES / NET WORTH)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              buildStatCard(
                title: 'INCOME',
                amount: '\$8,450',
                percent: '↑ +13%',
                colors: const [Color(0xFFEC27B5), Color(0xFFB51789)],
                titleColor: Colors.white70,
              ),
              const SizedBox(width: 12),
              buildStatCard(
                title: 'EXPENSES',
                amount: '\$2,847',
                percent: '↓ -4%',
                colors: const [Color(0xFFA8E01C), Color(0xFF6BA60E)],
                titleColor: const Color(0xFF2D4A05),
              ),
              const SizedBox(width: 12),
              buildStatCard(
                title: 'NET WORTH',
                amount: '\$45.2K',
                percent: '↑ +15%',
                colors: const [Color(0xFF47C5F4), Color(0xFF1D74A8)],
                titleColor: Colors.white70,
              ),
            ],
          ),
        ),

        const SizedBox(height: 22),

        // 3. CARTE GRAPHIQUE INCOME (Barres)
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(26),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Row(
                    children: [
                      CircleAvatar(
                        radius: 4,
                        backgroundColor: Color(0xFFF028B6),
                      ),
                      SizedBox(width: 8),
                      Text(
                        'INCOME',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A202C),
                        ),
                      ),
                    ],
                  ),
                  buildDetailsButton(),
                ],
              ),
              const SizedBox(height: 22),

              // Les 6 barres (Jan à Jun)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  buildBar('Jan', 86),
                  buildBar('Feb', 102),
                  buildBar('Mar', 112),
                  buildBar('Apr', 94),
                  buildBar('May', 120),
                  buildBar('Jun', 106),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 22),

        // 4. CARTE SPENDING BREAKDOWN (Donut + Légende)
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(26),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Row(
                    children: [
                      CircleAvatar(
                        radius: 4,
                        backgroundColor: Color(0xFFE5A93B),
                      ),
                      SizedBox(width: 8),
                      Text(
                        'SPENDING BREAKDOWN',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A202C),
                        ),
                      ),
                    ],
                  ),
                  buildDetailsButton(),
                ],
              ),
              const SizedBox(height: 24),

              // Graphique circulaire (Donut) avec le total au milieu
              SizedBox(
                width: 170,
                height: 170,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: const Size(170, 170),
                      painter: DonutChartPainter(),
                    ),
                    const Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Total',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          '\$2,847',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A202C),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Légende des dépenses
              buildLegendItem(const Color(0xFFD923A5), 'Shopping', '30%'),
              buildLegendItem(const Color(0xFFCCFF2E), 'Food', '20%'),
              buildLegendItem(const Color(0xFF47C5F4), 'Transport', '15%'),
              buildLegendItem(const Color(0xFF8A2BE2), 'Entertainment', '15%'),
              buildLegendItem(const Color(0xFFE5A93B), 'Other', '20%'),
            ],
          ),
        ),
      ],
    );
  }
}

// Classe simple pour dessiner le cercle coloré (Donut)
class DonutChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 16;
    final rect = Rect.fromCircle(center: center, radius: radius);

    // Les pourcentages et couleurs de chaque part
    final List<double> values = [0.30, 0.20, 0.15, 0.15, 0.20];
    final List<Color> colors = [
      const Color(0xFFD923A5), // Shopping (Rose)
      const Color(0xFFCCFF2E), // Food (Vert fluo)
      const Color(0xFF47C5F4), // Transport (Bleu clair)
      const Color(0xFF8A2BE2), // Entertainment (Violet)
      const Color(0xFFE5A93B), // Other (Jaune/Or)
    ];

    double startAngle = -pi / 2; // Commence en haut du cercle

    for (int i = 0; i < values.length; i++) {
      final sweepAngle = values[i] * 2 * pi;
      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 30;

      canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
