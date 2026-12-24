import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:table_master_mobile/core/errors/app_exception.dart';
import 'package:table_master_mobile/features/reservation/data/models/reservation_in.dart';
import 'package:table_master_mobile/features/reservation/data/models/reservation_out.dart';
import 'package:table_master_mobile/features/restaurant/presentation/widgets/new_reservation_snack_bar.dart';
import 'package:table_master_mobile/features/restaurant/presentation/widgets/service_reservation_card.dart';

ReservationOut reservation(ReservationStatus status) => ReservationOut(
  id: 7,
  createdAt: DateTime(2036, 7, 1),
  userId: 1,
  tableId: 2,
  restaurantId: 3,
  reservationDate: DateTime(2036, 7, 21, 19, 30),
  numberOfPeople: 4,
  status: status,
  guestName: 'Léa',
);

void main() {
  setUpAll(() => initializeDateFormatting('fr_FR'));
  testWidgets('valider traite une demande en un appui', (tester) async {
    ReservationStatus? sent;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ServiceReservationCard(
            reservation: reservation(ReservationStatus.enAttente),
            onStatusUpdate: (status) async => sent = status,
          ),
        ),
      ),
    );

    expect(find.text('Léa'), findsOneWidget);
    await tester.tap(find.text('Valider'));
    await tester.pump();
    expect(sent, ReservationStatus.validee);
  });

  testWidgets('refuser demande une confirmation', (tester) async {
    ReservationStatus? sent;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ServiceReservationCard(
            reservation: reservation(ReservationStatus.enAttente),
            onStatusUpdate: (status) async => sent = status,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Refuser'));
    await tester.pumpAndSettle();
    expect(sent, isNull);
    await tester.tap(find.text('Confirmer'));
    await tester.pumpAndSettle();
    expect(sent, ReservationStatus.annuleeResto);
  });

  testWidgets('historique ne propose aucune action de statut', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ServiceReservationCard(
            reservation: reservation(ReservationStatus.finie),
            onStatusUpdate: (_) async {},
          ),
        ),
      ),
    );
    expect(find.text('Terminée'), findsOneWidget);
    expect(find.text('Valider'), findsNothing);
    expect(find.text('Annuler'), findsNothing);
  });

  Widget cardWithError(Object error) => MaterialApp(
    home: Scaffold(
      body: Builder(
        builder:
            (context) => Column(
              children: [
                TextButton(
                  onPressed:
                      () => ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(newReservationSnackBar(onView: () {})),
                  child: const Text('annoncer'),
                ),
                ServiceReservationCard(
                  reservation: reservation(ReservationStatus.enAttente),
                  onStatusUpdate: (_) async => throw error,
                ),
              ],
            ),
      ),
    ),
  );

  testWidgets('un conflit affiche la raison du serveur sans attendre', (
    tester,
  ) async {
    const reason = 'La table est déjà occupée.';
    await tester.pumpWidget(
      cardWithError(const AppException(reason, statusCode: 409)),
    );
    await tester.tap(find.text('annoncer'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Valider'));
    await tester.pumpAndSettle();

    expect(find.text(reason), findsOneWidget);
    expect(find.text('Nouvelle demande de réservation !'), findsNothing);
  });

  testWidgets('une erreur inattendue garde le message générique', (
    tester,
  ) async {
    await tester.pumpWidget(cardWithError(StateError('interne')));
    await tester.tap(find.text('Valider'));
    await tester.pumpAndSettle();
    expect(find.text('Action impossible. Réessayez.'), findsOneWidget);
  });

  testWidgets("l'annonce de nouvelle demande disparaît seule", (tester) async {
    await tester.pumpWidget(cardWithError(StateError('inutile')));
    await tester.tap(find.text('annoncer'));
    await tester.pumpAndSettle();
    expect(find.text('Nouvelle demande de réservation !'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(find.text('Nouvelle demande de réservation !'), findsNothing);
  });
}
