# Coach endurance

Application web d'entraînement pour la course, le trail, la natation, le vélo et le triathlon.

- Plan jour par jour généré selon les objectifs (date, distance, D+, chrono visé), le nombre de séances par semaine et les repères (VMA, FTP, CSS, FC max).
- Allures, zones, exercices de renforcement et nutrition pour chaque séance.
- Journal : saisie manuelle ou import de fichiers .fit, .gpx, .tcx (exports Garmin Connect, Strava…), adaptation du volume selon le ressenti et la charge.
- Export des séances pour montre Garmin (.fit), home trainer (.zwo) et calendrier avec rappels (.ics).
- Installable sur l'écran d'accueil (PWA), fonctionne hors ligne.
- Accès protégé par un compte (e-mail + mot de passe).
  - Avec Supabase configuré (`config.js`) : comptes en ligne, synchronisation téléphone / ordinateur, réinitialisation du mot de passe par e-mail.
  - Sans configuration : comptes créés sur l'appareil, données chiffrées localement (AES-GCM, clé dérivée du mot de passe), sans synchronisation.

## Activer la synchronisation (Supabase, gratuit)
1. Crée un projet sur supabase.com.
2. SQL Editor › New query : colle le contenu de `supabase-setup.sql`, puis Run.
3. Authentication › URL Configuration : Site URL = l'adresse GitHub Pages du site ; ajoute la même adresse dans Redirect URLs.
4. Project Settings › API Keys : copie l'URL du projet et la clé publishable (ou anon) dans `config.js`. Jamais la clé secrète.
5. Pour réserver l'application à toi seul après avoir créé ton compte : Authentication › Sign In / Providers › désactive « Allow new users to sign up », et mets `signup: false` dans `config.js`.
