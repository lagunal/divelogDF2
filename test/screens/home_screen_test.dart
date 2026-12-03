import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:divedatapro/providers/dive_provider.dart';
import 'package:divedatapro/screens/home_screen.dart';
import 'package:divedatapro/models/dive_session.dart';
import 'package:divedatapro/models/user_profile.dart';
import 'package:divedatapro/services/dive_service.dart';

UserProfile _testProfile() => UserProfile(
      id: 'user-1',
      name: 'Ana',
      email: 'ana@example.com',
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

// Mock DiveProvider with sample data
class MockDiveProviderWithDives extends ChangeNotifier implements DiveProvider {
  @override
  Future<void> refreshUserProfile() async {}
  @override
  List<DiveSession> get allDives => _createMockDives();

  @override
  List<DiveSession> get recentDives => _createMockDives().take(3).toList();

  @override
  Map<String, dynamic> get statistics => {
        'totalDives': 5,
        'totalBottomTime': 250.0,
        'totalDiveTime': 275.0,
        'deepestDive': 30.0,
        'averageDepth': 18.5,
      };

  @override
  bool get isLoading => false;

  @override
  String? get error => null;

  @override
  bool get isInitialized => true;

  @override
  bool get isOnline => true;

  @override
  bool get isSyncing => false;

  @override
  int get pendingSyncCount => 0;

  @override
  SyncStatus get syncStatus => SyncStatus.completed;

  @override
  Future<void> initialize(String userId) async {}

  @override
  Future<void> manualSync() async {}

  @override
  Future<void> refreshData(String userId) async {}

  @override
  Future<void> createDive(DiveSession session) async {}

  @override
  Future<void> updateDive(DiveSession session) async {}

  @override
  Future<void> deleteDive(String id, String userId) async {}

  @override
  Future<List<String>> getUniqueLocations() async => ['Cozumel', 'Cancun'];

  @override
  Future<List<String>> getUniqueOperators() async => ['Dive Shop A'];

  @override
  DiveSession? getDiveById(String id) => null;

  @override
  UserProfile? get userProfile => _testProfile();

  @override
  bool get isPremium => false;

  @override
  void clear() {}

  @override
  void dispose() {
    super.dispose();
  }

  List<DiveSession> _createMockDives() {
    return List.generate(
        5,
        (i) => DiveSession(
              id: 'dive-$i',
              userId: 'user-1',
              cliente: 'Cliente $i',
              buque: 'Buque $i',
              operadoraBuceo: 'Operadora $i',
              direccionOperadora: 'Dirección $i',
              lugarBuceo: 'Lugar $i',
              tipoBuceo: 'Scuba',
              nombreBuzos: ['Buzo A', 'Buzo B'],
              supervisorBuceo: 'Supervisor',
              estadoMar: 2,
              visibilidad: 20,
              temperaturaSuperior: 25,
              temperaturaAgua: 24,
              corrienteAgua: 'Leve',
              tipoAgua: 'Salada',
              horaEntrada: DateTime.now().subtract(Duration(days: i)),
              maximaProfundidad: 20.0 + i,
              tiempoIntervaloSuperficie: 60,
              tiempoFondo: 45.0 + i * 5,
              tiempoTotalInmersion: 50.0 + i * 5,
              horaSalida: DateTime.now()
                  .subtract(Duration(days: i))
                  .add(const Duration(hours: 1)),
              descripcionTrabajo: 'Trabajo $i',
              descompresionUtilizada: 'Ninguna',
              tiempoSupervisionAcumulado: 2.0,
              tiempoBuceoAcumulado: 1.0,
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
            ));
  }
}

// Mock DiveProvider with no dives (empty state)
class MockDiveProviderEmpty extends ChangeNotifier implements DiveProvider {
  @override
  Future<void> refreshUserProfile() async {}
  @override
  List<DiveSession> get allDives => [];

  @override
  List<DiveSession> get recentDives => [];

  @override
  Map<String, dynamic> get statistics => {
        'totalDives': 0,
        'totalBottomTime': 0.0,
        'deepestDive': 0.0,
        'averageDepth': 0.0,
      };

  @override
  bool get isLoading => false;

  @override
  String? get error => null;

  @override
  bool get isInitialized => true;

  @override
  Future<void> initialize(String userId) async {}

  @override
  Future<void> refreshData(String userId) async {}

  @override
  Future<void> createDive(DiveSession session) async {}

  @override
  Future<void> updateDive(DiveSession session) async {}

  @override
  Future<void> deleteDive(String id, String userId) async {}

  @override
  Future<List<String>> getUniqueLocations() async => [];

  @override
  Future<List<String>> getUniqueOperators() async => [];

  @override
  DiveSession? getDiveById(String id) => null;

  @override
  bool get isOnline => true;

  @override
  bool get isSyncing => false;

  @override
  int get pendingSyncCount => 0;

  @override
  SyncStatus get syncStatus => SyncStatus.completed;

  @override
  Future<void> manualSync() async {}

  @override
  UserProfile? get userProfile => _testProfile();

  @override
  bool get isPremium => false;

  @override
  void clear() {}

  @override
  void dispose() {
    super.dispose();
  }
}

Widget _buildHome(DiveProvider provider) => MaterialApp(
      home: ChangeNotifierProvider<DiveProvider>.value(
        value: provider,
        child: const HomeScreen(),
      ),
    );

void main() {
  group('HomeScreen Widget Tests', () {
    testWidgets('shows greeting, last dive, statistics and recent dives',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildHome(MockDiveProviderWithDives()));
      await tester.pumpAndSettle();

      expect(find.text('Hola, Ana!'), findsOneWidget);
      expect(find.text('Última Inmersión'), findsOneWidget);
      expect(find.text('Estadísticas'), findsOneWidget);
      expect(find.text('5'), findsOneWidget);
      expect(find.text('275 min'), findsOneWidget);
      expect(find.text('30.0 m'), findsOneWidget);
      expect(find.text('Inmersiones Recientes'), findsOneWidget);
      // The newest dive appears in the highlight card and in the list.
      expect(find.text('Lugar 0'), findsNWidgets(2));
      expect(find.text('Lugar 2'), findsOneWidget);
    });

    testWidgets('keeps a single "Ver todas" next to recent dives',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildHome(MockDiveProviderWithDives()));
      await tester.pumpAndSettle();

      expect(find.text('Nueva Inmersión'), findsOneWidget);
      expect(find.bySubtype<FilledButton>(), findsOneWidget);
      expect(find.text('Ver todas'), findsOneWidget);
    });

    testWidgets('shows empty state correctly when no dives',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildHome(MockDiveProviderEmpty()));
      await tester.pumpAndSettle();

      expect(find.text('No hay inmersiones'), findsOneWidget);
      expect(find.text('Agregar Inmersión'), findsOneWidget);
      expect(find.text('Nueva Inmersión'), findsOneWidget);
      expect(find.text('Última Inmersión'), findsNothing);
      expect(find.text('Ver todas'), findsNothing);
      expect(find.text('0'), findsOneWidget);
      expect(find.text('—'), findsNWidgets(2));
    });

    testWidgets('does not overflow on a narrow phone with large text',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);

      await tester.pumpWidget(_buildHome(MockDiveProviderWithDives()));
      await tester.pumpAndSettle();
      await tester.drag(find.byType(ListView), const Offset(0, -2000));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  });
}
