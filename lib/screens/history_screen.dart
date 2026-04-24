import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/safety_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final records = context.watch<SafetyProvider>().records;

    return Scaffold(
      appBar: AppBar(title: const Text('Tarama Gecmisi')),
      body: records.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Henuz kayit yok. Ana ekrandan ilk mesafe taramasi yapilabilir.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(20),
              itemBuilder: (context, index) {
                final item = records[index];
                final isReached = item.status == 'ulasildi';
                final isNear = item.status == 'yaklasti';
                return Card(
                  child: ListTile(
                    minTileHeight: 72,
                    leading: CircleAvatar(
                      backgroundColor: isReached || isNear
                          ? const Color(0xFFDDF3E7)
                          : const Color(0xFFFFE2DE),
                      child: Icon(
                        isReached
                            ? Icons.verified_user_outlined
                            : isNear
                                ? Icons.near_me_outlined
                                : Icons.explore_off_outlined,
                      ),
                    ),
                    title: Text(
                      switch (item.status) {
                        'ulasildi' => 'Hedefe ulasildi',
                        'yaklasti' => 'Hedefe yaklasildi',
                        _ => 'Hedef hala uzakta',
                      },
                    ),
                    subtitle: Text(
                      '${item.timestamp.toLocal()}\n${item.note.isEmpty ? 'Not yok' : item.note}',
                    ),
                    isThreeLine: true,
                  ),
                );
              },
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemCount: records.length,
            ),
    );
  }
}
