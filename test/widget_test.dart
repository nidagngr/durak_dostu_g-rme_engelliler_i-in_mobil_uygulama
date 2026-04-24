import 'package:provider/provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ozel_bireyler_app/main.dart';
import 'package:ozel_bireyler_app/providers/safety_provider.dart';
import 'package:ozel_bireyler_app/services/storage_service.dart';

void main() {
  testWidgets('renders app shell', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => SafetyProvider(StorageService()),
        child: const SafeRoutineApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Durak Dostu'), findsOneWidget);
  });
}
