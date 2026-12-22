# Journal des versions de TableMaster Mobile

Les releases Android et web sont reliées à un commit, un run CI et une release
Sentry. Les anomalies corrigées doivent référencer leur issue dans le dépôt API.

## [Non publié]

### Corrigé

- Écran Service : une validation refusée affiche la raison donnée par le serveur
  (par exemple un conflit de table) au lieu de « Action impossible ».
- Écran Service : l'annonce « Nouvelle demande de réservation ! » disparaît
  seule et ne masque plus les messages d'erreur.

## [1.0.2+72] - 2026-11-20

Entrée rédigée a posteriori le 22/12/2026 à partir de l'historique Git. Elle
regroupe les versions publiées depuis la `1.0.2+48` (`+51` à `+72`).

### Ajouté

- Nouvelle interface, palette claire et sombre accessible, nouveau logo.
- Écran Service du restaurateur : demandes, confirmations et plan de salle.
- Suivi des réservations client et historique daté.

### Modifié

- Découverte des restaurants : liste et carte séparées.
- Parcours de réservation avec proposition automatique d'une table adaptée.
- Migration des domaines de production.

### Corrigé

- Temps réel perdu après une reconnexion.
- Build Android de la CI fixé sur Java 21.

## [1.0.2+48] - 2026-08-09

### Ajouté

- Release Sentry explicite alignée avec la version de l'APK.
- APK signé avec une clé de release stable injectée par GitHub Secrets.
- Somme SHA-256, résultats de tests et journal joints à GitHub Releases.
- Suivi Dependabot des dépendances Flutter, Docker et GitHub Actions.

### Modifié

- Numéro de build Android unique basé sur le numéro de run GitHub Actions.
- Tag de release au format `mobile-v1.0.2+<run>`.

### Validation

- `flutter analyze`, formatage, 41 tests, build web et APK release réussis.
- APK `tablemaster-prod.apk` signé avec la clé stable, checksum SHA-256 validé.
- Certificat contrôlé avec `apksigner` et conforme à l'empreinte attendue.
- Web déployé sur le VPS et recette APK confirmée par le candidat.

## [1.0.1] - 2026-07-14

### Ajouté

- Sentry Flutter, navigation instrumentée, builds web/APK et GitHub Releases.

[1.0.2+72]: https://github.com/TableMasterProject/TableMasterMobile/releases/tag/mobile-v1.0.2%2B72
[1.0.2+48]: https://github.com/TableMasterProject/TableMasterMobile/releases/tag/mobile-v1.0.2%2B48
[1.0.1]: https://github.com/TableMasterProject/TableMasterMobile/commit/319bf2019d58aa2a40330238d3ce22c85cb55c9f
