import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/safety_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final TextEditingController _landmarkController;

  @override
  void initState() {
    super.initState();
    final provider = context.read<SafetyProvider>();
    _landmarkController = TextEditingController(text: provider.landmarkName);
  }

  @override
  void dispose() {
    _landmarkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SafetyProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Ayarlar')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Hedef nokta adi',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _landmarkController,
                    decoration: const InputDecoration(
                      labelText: 'Ornek: Kampus ana girisi',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () => provider.saveLandmarkName(
                        _landmarkController.text,
                      ),
                      child: const Text('Kaydet'),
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
                    'Yaklasma uyari yaricapi',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text('${provider.safeRadiusInMeters.round()} metre'),
                  Slider(
                    min: 20,
                    max: 150,
                    divisions: 13,
                    label: '${provider.safeRadiusInMeters.round()} m',
                    value: provider.safeRadiusInMeters,
                    onChanged: provider.updateSafeRadius,
                  ),
                  const Text(
                    'Durak, sinif kapisi veya bina girisine yaklasirken hangi mesafede titreşim uyarisi alinacagini belirler.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: const Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Erisilebilirlik taahhudu',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 12),
                  Text('Tum ana eylemler 48 dp ustu dokunma alanina sahip.'),
                  Text('Yuksek kontrastli renkler ve sade dil kullaniliyor.'),
                  Text('Ekran okuyucu duyurulari ve dokunsal geri bildirim destekleniyor.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
