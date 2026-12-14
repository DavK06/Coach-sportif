# Coach endurance

Application web d'entraînement pour la course, le trail, la natation, le vélo et le triathlon.

- Plan jour par jour généré selon les objectifs (date, distance, D+, chrono visé), le nombre de séances par semaine et les repères (VMA, FTP, CSS, FC max).
- Allures, zones, exercices de renforcement et nutrition pour chaque séance.
- Journal : saisie manuelle ou import de fichiers .fit, .gpx, .tcx (exports Garmin Connect, Strava…), adaptation du volume selon le ressenti et la charge.
- Export des séances pour montre Garmin (.fit), home trainer (.zwo) et calendrier avec rappels (.ics).
- Installable sur l'écran d'accueil (PWA), fonctionne hors ligne.
- Accès protégé par un compte (e-mail + mot de passe) créé sur l'appareil. Les données sont chiffrées (AES-GCM, clé dérivée du mot de passe par PBKDF2) et restent sur l'appareil : pas de serveur, pas de synchronisation, pas de réinitialisation du mot de passe. Pense à exporter une sauvegarde (Profil).

## Mise en ligne
GitHub › Settings › Pages › Source : « Deploy from a branch », branche `main`, dossier `/ (root)`.
