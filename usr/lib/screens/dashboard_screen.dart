import 'package:flutter/material.dart';
import '../widgets/vswr_chart.dart';
import '../widgets/return_loss_chart.dart';
import '../widgets/radiation_pattern.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 800;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Antenna Test & Measurement'),
        elevation: 2,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Live Metrics',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              if (isMobile) ...[
                const _MetricCard(title: 'VSWR', child: VswrChart()),
                const SizedBox(height: 16),
                const _MetricCard(title: 'Return Loss (S11)', child: ReturnLossChart()),
                const SizedBox(height: 16),
                const _MetricCard(title: 'Radiation Pattern', child: RadiationPattern()),
              ] else ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: const [
                          _MetricCard(title: 'VSWR', child: VswrChart()),
                          SizedBox(height: 16),
                          _MetricCard(title: 'Return Loss (S11)', child: ReturnLossChart()),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 1,
                      child: const _MetricCard(title: 'Radiation Pattern', child: RadiationPattern()),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _MetricCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 300,
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}
