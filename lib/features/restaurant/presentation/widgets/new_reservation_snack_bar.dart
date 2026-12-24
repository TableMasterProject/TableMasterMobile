import 'package:flutter/material.dart';

/// Annonce une nouvelle demande, puis s'efface seule : sans `persist: false`,
/// un SnackBar avec action reste affiché et masque les messages suivants.
SnackBar newReservationSnackBar({required VoidCallback onView}) => SnackBar(
  content: const Text('Nouvelle demande de réservation !'),
  backgroundColor: Colors.green,
  behavior: SnackBarBehavior.floating,
  duration: const Duration(seconds: 4),
  persist: false,
  action: SnackBarAction(
    label: 'Voir',
    textColor: Colors.white,
    onPressed: onView,
  ),
);
