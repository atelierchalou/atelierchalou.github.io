# Mon site photo

## 1. Mise en ligne (une seule fois)
1. Sur GitHub, créez un dépôt **public** (ex. `mes-photos`).
2. Envoyez-y `index.html` et `photos.json`.
3. Dans `index.html`, modifiez le bloc `CONFIG` (titre, sous-titre, votre nom).
4. Dépôt > Settings > Pages > Source : « Deploy from a branch », branche `main`, dossier `/ (root)`.
5. Le site apparaît sous `https://VOTRE-PSEUDO.github.io/mes-photos/`.

## 2. Jeton pour ajouter des photos
GitHub > Settings > Developer settings > Personal access tokens > **Fine-grained tokens** > Generate :
- Repository access : **Only select repositories** > votre dépôt
- Permissions > Repository permissions > **Contents : Read and write**
- Choisissez une date d'expiration.

Sur le site, cliquez sur la clé en haut à droite, collez le jeton : « + Ajouter » apparaît.
Les photos sont réduites (2200 px) et les données GPS/EXIF supprimées avant l'envoi.
Les ajouts apparaissent pour les visiteurs après ~1 minute.

## Logo
- `logo.png` (fond transparent) s'affiche en haut du site, en clair sur le fond sombre, et sur la carte avec le QR code.
- Pour le changer, remplacez `logo.png` par un autre PNG à fond transparent (traits foncés) du même nom. Pour le retirer, mettez `logo: ""` dans `CONFIG`.

## 3. Albums
- L'accueil affiche une couverture par album. À l'ajout, choisissez un album ou tapez un nouveau nom.
- Dans `photos.json`, chaque photo a un champ `"album"` (sans lui : « Divers »).
- Lien direct d'un album : `.../#a/Voyages`.

## 4. Vidéos
- **Petits clips** : dans « + Ajouter », choisissez un fichier MP4 (H.264), 50 Mo maximum, idéalement moins de 20 Mo. Il est enregistré dans le dépôt, sans publicité. Les vidéos d'iPhone en HEVC peuvent ne pas se lire partout : réglez l'appareil sur « Le plus compatible » ou convertissez-les.
- **Films et interviews longs** : collez un lien YouTube, Vimeo ou Dailymotion dans le champ prévu. Pour YouTube, choisissez « non répertoriée ». Le site utilise l'adresse YouTube sans cookies et sans vidéos suggérées d'autres chaînes.
- Les vidéos apparaissent comme des polaroïds avec un bouton de lecture. Vous pouvez les ranger dans un album « Films ».
- Interviews : gardez l'accord des personnes filmées.

## 5. Droit à l'image
- Le lien « Droit à l'image » en bas du site ouvre une page avec : l'adresse pour demander un retrait, et un **modèle d'autorisation** à faire signer (photos, vidéos, interviews, mineurs).
- Renseignez `contact` (votre e-mail) et `author` dans `CONFIG` : ils sont insérés automatiquement dans le modèle.
- « Imprimer / PDF » donne un document propre à faire signer ou à envoyer ; « Copier le texte » permet de le coller dans un message.
- À chaque ajout, une case à cocher rappelle que les personnes reconnaissables ont donné leur accord.
- Conservez les autorisations signées (une photo ou un scan suffit). Le modèle est indicatif et ne remplace pas un conseil juridique.

## 6. Carte avec QR code
- Envoyez aussi `carte.html` dans le dépôt, puis ouvrez `https://VOTRE-PSEUDO.github.io/mes-photos/carte.html` : l'adresse du site, le titre et votre nom sont remplis tout seuls (modifiables).
- Bouton « Imprimer / enregistrer en PDF » : une carte de 85 × 55 mm, ou une planche A4 de 10 cartes à découper. Version sombre ou claire (moins d'encre).
- Scannez le QR code avec votre téléphone avant d'imprimer en nombre.

## 7. Commentaires des visiteurs (Supabase, gratuit)
1. Créez un compte sur supabase.com, puis un projet (notez le mot de passe de base, vous n'en aurez pas besoin ensuite).
2. Menu **SQL Editor** : collez le contenu de `supabase.sql`, cliquez **Run**.
3. Menu **Project Settings > API** : copiez **Project URL** et la clé **anon public**.
4. Collez-les dans `CONFIG` (`supabaseUrl`, `supabaseKey`) dans `index.html`. La clé anon est publique par conception : la sécurité vient des règles du fichier SQL.
5. **Valider** : Supabase > **Table Editor** > `comments`. Les nouveaux commentaires ont `approved = false`. Cochez la case `approved` pour les publier, supprimez la ligne pour les refuser.

Supabase n'envoie pas d'alerte par défaut : consultez la table de temps en temps (filtre `approved = false`).

## Nom de domaine personnalisé
Renseignez `owner` et `repo` dans `CONFIG`.
