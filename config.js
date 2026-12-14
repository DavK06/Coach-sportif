// Réglages de connexion (Supabase › Project Settings › API Keys).
// url : l'adresse du projet, ex. https://abcdefgh.supabase.co
// key : la clé « publishable » (sb_publishable_…) ou l'ancienne clé « anon ». Elle est publique, c'est normal qu'elle soit ici.
//       Ne mets JAMAIS la clé secrète (sb_secret_… / service_role).
// signup : false pour masquer le bouton « Créer un compte » (à combiner avec la fermeture des inscriptions dans Supabase).
// Laisse url et key vides pour utiliser l'application sans connexion (données sur l'appareil).
window.COACH_CONFIG = { url: '', key: '', signup: true };
