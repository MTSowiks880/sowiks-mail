SOWIKS MAIL — VERSION SANS DOSSIERS

Cette version utilise un seul fichier index.html à la racine : pas de dossier app/, lib/ ou src/.
C'est un site statique compatible avec un déploiement Vercel depuis GitHub.

INSTALLATION
1. Crée un projet Supabase.
2. Dans Authentication, désactive les inscriptions publiques et crée ton utilisateur.
3. Dans SQL Editor, exécute schema.sql.
4. Dans Supabase > Project Settings > API, copie Project URL et la clé publique (anon/publicable).
5. Dans index.html, remplace COLLE_ICI_TON_PROJECT_URL et COLLE_ICI_TA_CLE_PUBLIQUE.
6. Commit les changements GitHub. Vercel redéploiera automatiquement.

IMPORTANT
- La clé publique Supabase est destinée au navigateur. Ne mets jamais une service_role key dans index.html.
- La sécurité des alias est assurée par les politiques RLS et le contrôle de 30 adresses dans PostgreSQL.
- Crée uniquement ton utilisateur depuis Supabase, sans inscription publique.
- Les alias affichés ne sont PAS encore de vraies boîtes e-mail. Pour envoyer/recevoir, il faut acheter/vérifier un domaine pris en charge et brancher un fournisseur mail avec DNS MX, SPF, DKIM et DMARC.
- Le nom de domaine sowiks.mail doit être vérifié comme réellement enregistrable avant de l'utiliser.
