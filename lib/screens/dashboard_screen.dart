import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/safety_provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final TextEditingController _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SafetyProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Durak Dostu'),
        actions: <Widget>[
          IconButton(
            tooltip: 'Gecmis',
            onPressed: () => context.push('/history'),
            icon: const Icon(Icons.history_rounded),
          ),
          IconButton(
            tooltip: 'Ayarlar',
            onPressed: () => context.push('/settings'),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: <Widget>[
            Semantics(
              label: 'Uygulama ozeti',
              child: _HeroCard(provider: provider),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Bulundugun noktayi hizli tara',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Uygulama anlik konumu alip hedefe ne kadar yaklasildigini hem duyurur hem titresimle hissettirir.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _noteController,
                      minLines: 2,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        labelText: 'Ortam notu',
                        hintText: 'Ornek: Solumda kaldirim rampasi var.',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: provider.isBusy
                            ? null
                            : () async {
                                await provider.performCheckIn(
                                  note: _noteController.text,
                                );
                                if (context.mounted) {
                                  _noteController.clear();
                                }
                              },
                        icon: const Icon(Icons.assistant_navigation),
                        label: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          child: Text('Hedefe uzakligi olc'),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Mobil rehber araclari',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: <Widget>[
                        _FeatureChip(
                          icon: Icons.location_on_outlined,
                          label: provider.safeLatitude == null
                              ? 'Hedef nokta kurulacak'
                              : 'Hedef konum hazir',
                        ),
                        const _FeatureChip(
                          icon: Icons.offline_bolt_outlined,
                          label: 'Offline kayit',
                        ),
                        const _FeatureChip(
                          icon: Icons.vibration_rounded,
                          label: 'Dokunsal sinyal',
                        ),
                        _FeatureChip(
                          icon: Icons.place_outlined,
                          label: provider.landmarkName,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: provider.isBusy
                            ? null
                            : provider.setCurrentLocationAsSafeZone,
                        icon: const Icon(Icons.bookmark_add_outlined),
                        label: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          child: Text('Mevcut konumu hedef olarak kaydet'),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed:
                            provider.isBusy ? null : provider.triggerCalmingMode,
                        icon: const Icon(Icons.vibration_rounded),
                        label: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          child: Text('Titresimli yon sinyalini dene'),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (provider.message != null) ...<Widget>[
              const SizedBox(height: 16),
              Semantics(
                liveRegion: true,
                label: provider.message,
                child: Card(
                  color: const Color(0xFFE3F3EB),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      provider.message!,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.provider});

  final SafetyProvider provider;

  @override
  Widget build(BuildContext context) {
    final lastRecord = provider.records.isEmpty ? null : provider.records.first;
    final statusText = switch (lastRecord?.status) {
      'ulasildi' => 'Son taramada hedef noktaya ulasildi.',
      'yaklasti' => 'Son taramada hedef noktaya yaklasildi.',
      'uzak' => 'Son taramada hedef nokta hala uzakti.',
      _ => 'Henuz mesafe taramasi yapilmadi.',
    };

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: <Color>[Color(0xFF0A5C5A), Color(0xFF1F8A70)],
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Gorme engelli kullanicilar icin hedef noktaya dokunsal rehber',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 12),
          Text(
            'Otobus duragi, sinif kapisi veya eczane gibi sabit noktalar icin GPS, titresim ve ekran okuyucu duyurulari sunar.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.white.withValues(alpha: 0.92),
                ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              statusText,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  const _FeatureChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: false,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFE8F1ED),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(icon, size: 18),
            const SizedBox(width: 8),
            Text(label),
          ],
        ),
      ),
    );
  }
}
