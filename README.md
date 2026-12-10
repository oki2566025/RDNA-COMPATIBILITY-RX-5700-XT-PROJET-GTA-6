# RDNA-1-2-Compatibility-Project-GTA-6

**Projet communautaire — okigamer25**

**Discord :** `okigamer25`

**Projet de référence :**
- https://git.gtahub.st/github/iceboerg00--larp-amd
- https://git.gtahub.st/github/bymsec--victory-rx580

## 📦 Binaires indispensables

**Le téléchargement des binaires est obligatoire pour pouvoir démarrer correctement le portage.**

Les fichiers binaires n'étant pas inclus directement dans ce dépôt en raison de leur taille, ils sont disponibles séparément.

Après téléchargement, extrayez le contenu de l'archive ZIP et placez **tous les fichiers binaires directement à la racine du projet**, dans le dossier principal, au même niveau que les autres fichiers du dépôt.

Sans ces fichiers, le lancement du portage peut échouer.


**⬇️ TÉLÉCHARGER LES BINAIRES :**

https://github.com/oki2566025/RDNA-COMPATIBILITY-RX-5700-XT-PROJET-GTA-6/releases

---

# Sommaire

1. [Présentation du projet](#1-présentation-du-projet)
2. [Rapport technique — Amélioration du rendu graphique de GTA VI avec LARP-AMD](#2-rapport-technique--amélioration-du-rendu-graphique-de-gta-vi-avec-larp-amd)
3. [Modifications techniques réalisées](#3-modifications-techniques-réalisées)
4. [Arborescence complète des fichiers connus](#4-arborescence-complète-des-fichiers-connus)
5. [Résultats des validations techniques](#5-résultats-des-validations-techniques)
6. [Problème découvert : binaire distribué obsolète](#6-problème-découvert--binaire-distribué-obsolète)
7. [Résultats après synchronisation du binaire](#7-résultats-après-synchronisation-du-binaire)
8. [Problèmes encore ouverts](#8-problèmes-encore-ouverts)
9. [Éléments de lancement et de distribution](#9-éléments-de-lancement-et-de-distribution)
10. [Périmètre et restrictions](#10-périmètre-et-restrictions)
11. [Prochaines étapes](#11-prochaines-étapes)
12. [Conclusion](#12-conclusion)

# Captures d'écran

## État avant les modifications

![État avant les modifications](https://image.noelshack.com/fichiers/2026/50/2/1796740962-avant.jpg)

## État après les premières modifications

### Captures des différents tests et résultats visuels

**Test visuel**

![Test visuel](https://image.noelshack.com/fichiers/2026/50/3/1796851185-2026-12-09-21h56-59.jpg)

**Test visuel**

![Test visuel](https://image.noelshack.com/fichiers/2026/50/3/1796851191-2026-12-09-21h57-44.jpg)

**Test visuel**

![Test visuel](https://image.noelshack.com/fichiers/2026/50/3/1796851197-2026-12-09-22h13-53.jpg)

**Test visuel**

![Test visuel](https://image.noelshack.com/fichiers/2026/50/3/1796851203-2026-12-09-22h14-52.jpg)

**Test visuel**

![Test visuel](https://image.noelshack.com/fichiers/2026/50/3/1796851210-2026-12-09-22h14-54.jpg)

**Test visuel**

![Test visuel](https://image.noelshack.com/fichiers/2026/50/3/1796851217-2026-12-09-22h14-56.jpg)

**Test visuel**

![Test visuel](https://image.noelshack.com/fichiers/2026/50/3/1796851238-2026-12-09-22h15-53.jpg)

**Test visuel**

![Test visuel](https://image.noelshack.com/fichiers/2026/50/3/1796851248-2026-12-09-22h16-22.jpg)

**Test visuel**

![Test visuel](https://image.noelshack.com/fichiers/2026/50/3/1796851256-2026-12-09-22h16-29.jpg)

**Test visuel**

![Test visuel](https://image.noelshack.com/fichiers/2026/50/3/1796851263-2026-12-09-22h17-57.jpg)

**Test visuel**

![Test visuel](https://image.noelshack.com/fichiers/2026/50/3/1796851270-2026-12-09-22h18-39.jpg)

**Test visuel**

![Test visuel](https://image.noelshack.com/fichiers/2026/50/3/1796851278-2026-12-09-22h16-43.png)

### Derniers tests visuels

![Dernier test visuel](https://image.noelshack.com/fichiers/2026/50/3/1796854937-2026-12-09-22h55-11.jpg)

![Dernier test visuel](https://image.noelshack.com/fichiers/2026/50/3/1796854937-2026-12-09-22h55-19.jpg)

---

# 1. Présentation du projet

Projet communautaire visant à améliorer la compatibilité du portage LARP/CNF avec les GPU AMD RDNA 1 et RDNA 2, notamment les Radeon RX 5000 et RX 6000.

L'objectif prioritaire est de restaurer progressivement le rendu graphique sur des cartes comme la RX 5700 XT (RDNA 1 / gfx1010).

**État actuel :** les premiers correctifs permettent de rendre visibles certains éléments des personnages, notamment les cheveux et la pilosité. Le rendu du monde reste incomplet : bâtiments, terrains et nombreux éléments sont encore invisibles ou incorrectement affichés.

## Axes de développement

- Compatibilité DirectX 12, D3D12 et DXIL.
- Adaptation des shaders et des pipelines graphiques.
- Émulation des barycentriques.
- Solution alternative aux Mesh Shaders pour RDNA 1.
- Compatibilité des ressources.
- Amélioration des performances.

## Matériel concerné

Le développement et les essais présentés dans ce rapport concernent principalement les architectures AMD suivantes :

- **AMD Radeon RX 5000 — RDNA 1 :** architecture de référence des travaux, avec une AMD Radeon RX 5700 XT 8 Go (`gfx1010`) utilisée pour les essais principaux.
- **AMD Radeon RX 6000 — RDNA 2 :** deuxième architecture ciblée par les adaptations du projet.

La RX 5700 XT constitue la plateforme de référence de ce rapport. Les résultats décrits ici correspondent à cette configuration et ne constituent pas une validation universelle de tous les modèles RDNA 1 et RDNA 2.

**Limite matérielle :** la RX 5700 XT RDNA 1 ne prend pas en charge matériellement les Mesh Shaders. Le fallback barycentrique VS+PS décrit dans ce rapport concerne les coordonnées barycentriques et ne constitue pas une émulation complète des Mesh Shaders.

## Dépannage et diagnostic

Les problèmes doivent être analysés à partir des journaux produits par le lancement concerné. Les symptômes ne doivent pas être considérés comme corrigés sans vérification.

| Problème rencontré | Vérification à effectuer |
|---|---|
| 💥 Plantage pendant la compilation des shaders | Examiner les erreurs de compilation et les journaux du lancement. |
| 🖥️ Perte du périphérique graphique | Examiner les erreurs DirectX 12 et les données de diagnostic GPU. |
| 🎮 Saccades pendant le jeu | Examiner les attentes de pipelines, les temps de compilation et les journaux de performance. |
| 🗺️ Carte, menus ou éléments du monde incorrectement affichés | Examiner les shaders concernés, les ressources et les pipelines graphiques. |
| 🎨 Cheveux, poils ou personnages incorrectement rendus | Examiner les interpolations, les coordonnées barycentriques et les shaders Vertex et Pixel. |
| 💾 Échec d'allocation mémoire | Examiner les erreurs d'allocation et les ressources disponibles. |
| 🧬 Fonctionnalités Mesh Shaders non prises en charge | Tenir compte de l'absence de prise en charge matérielle sur la RX 5700 XT RDNA 1. |

Ces indications sont des pistes de diagnostic adaptées aux problèmes identifiés dans le projet. Elles ne constituent pas des réglages universels ni des correctifs garantis.

## Signaler un problème

Pour faciliter l'analyse d'un problème, transmettre les informations suivantes :

- Le modèle exact de la carte graphique AMD.
- La version du pilote graphique.
- Le processeur utilisé.
- La quantité de mémoire vive (RAM).
- Le mode de console utilisé : Series S ou Series X.
- Les journaux du lancement qui présente le problème.

📦 Joindre une archive des journaux DEBUG correspondants permet d'examiner les erreurs de shaders, les refus de pipelines et les problèmes de compatibilité.

**Important :** les anciens journaux ne doivent pas servir de preuve pour un nouveau lancement. Chaque diagnostic doit être associé aux fichiers produits pendant le test concerné.

## Compilation depuis les sources

Environnement de développement indiqué pour le projet :

- Windows 10 ou Windows 11 64 bits.
- Rust, conformément à la version indiquée dans `rust-toolchain.toml`.
- Visual Studio 2022 et ses outils de compilation C++.
- Windows SDK.
- DirectX Shader Compiler (`dxc.exe`).

Commande de compilation :

```powershell
cargo build --release -p larp
```

Projet expérimental et collaboratif : aucune compatibilité complète n'est revendiquée à ce stade. Chaque correction doit être documentée et validée par des tests de rendu réels, et pas uniquement par une compilation réussie.

---

# 2. Rapport technique — Amélioration du rendu graphique de GTA VI avec LARP-AMD

## 2.1. Objectif technique

Corriger le rendu 3D de GTA VI dans le port LARP/CNF sur une carte graphique AMD Radeon RX 5700 XT 8 Go (RDNA 1 / gfx1010), en utilisant le mode d'émulation Xbox Series S.

L'objectif est de rétablir le fonctionnement du pipeline graphique D3D12, notamment :

- La prise en charge des shaders Vertex et Pixel.
- La gestion des coordonnées barycentriques.
- L'interpolation des attributs des sommets.
- La création des pipelines graphiques refusés par le pilote AMD.
- La cohérence visuelle du rendu 3D dans le jeu.

La première phase concerne uniquement le fallback barycentrique VS+PS. Elle ne doit pas être confondue avec une émulation complète de toutes les fonctionnalités graphiques Xbox.

## 2.2. Configuration conservée

| Élément | Configuration |
|---|---|
| GPU | AMD Radeon RX 5700 XT 8 Go |
| Architecture | RDNA 1 |
| Identifiant GPU | 1002:731F |
| Architecture shader | gfx1010 |
| Mode console | Xbox Series S |
| Résolution | 1280 × 720 |
| Fréquence cible | 30 FPS |
| Heap first lane | Activé |
| Wave lanes | 32 |
| XeSS Frame Generation | Désactivé |
| Upscaler | FSR |
| Mode upscaler | Ultra Performance |
| Anti-Lag 2 | Activé |

---

# 3. Modifications techniques réalisées

## 3.1. Correctif RDNA 1 / RDNA 2 — heap-index

**Fichier complet :**

`C:\Users\OKI\AppData\Local\AmericasLauncher\larp-main\crates\larp-shader\src\emit\amdgen.rs`

Un workaround concernant la génération et l'utilisation des heap-index a été intégré pour RDNA 1 et RDNA 2.

**Objectif :**

- Éviter les incompatibilités de génération de shaders liées à cette architecture AMD.
- Améliorer la compatibilité des accès aux ressources GPU.
- Conserver le fonctionnement du chemin de génération AMD.

Le paramètre `heap_first_lane` était déjà activé et n'a pas été identifié comme la cause principale du problème.

## 3.2. Fallback barycentrique VS+PS

**Fichier complet :**

`C:\Users\OKI\AppData\Local\AmericasLauncher\larp-main\crates\larp-shader\src\emit\lower.rs`

Le fallback barycentrique a été ajouté pour les GPU qui ne prennent pas nativement en charge les barycentriques D3D12.

**Travaux réalisés :**

- Détection de l'absence de prise en charge native.
- Génération des sémantiques synthétiques.
- Traitement de l'interpolation perspective et linéaire.
- Gestion des modes centre, centroïde et échantillon.
- Intégration de gardes pour conserver le chemin natif lorsque les barycentriques sont disponibles.

Le fallback utilise notamment les éléments `LARPBARY`, `LARPP1` et `LARPP2`.

## 3.3. Nouveau module d'émulation barycentrique

**Nouveau fichier indiqué dans le rapport :**

`C:\Users\OKI\AppData\Local\AmericasLauncher\larp-main\crates\larp-shader\src\emit\bary.rs`

Ce module implémente un Geometry Shader d'émulation barycentrique.

**Fonctionnalités :**

- Génération des trois sommets du triangle.
- Attribution des coordonnées barycentriques de base.
- Duplication des attributs nécessaires à l'interpolation.
- Transmission de la position.
- Gestion des informations clip/cull.
- Transmission des render targets.
- Gestion du viewport.
- Transmission du primitive ID et du front face.

La présence du module ne prouve pas à elle seule que tous les cas de rendu sont correctement pris en charge visuellement.

## 3.4. Détection des capacités du GPU

**Fichier complet :**

`C:\Users\OKI\AppData\Local\AmericasLauncher\larp-main\crates\larp-gpu\src\host.rs`

Ajout de la détection des capacités matérielles, notamment :

- `D3D12_OPTIONS3.BarycentricsSupported`.
- Les capacités Mesh Shaders.
- Les capacités Depth Bounds.
- Le niveau de prise en charge du Ray Tracing.

Cette détection permet de choisir entre le chemin natif et le fallback barycentrique.

## 3.5. Intégration dans les pipelines graphiques

**Fichier complet indiqué dans le rapport :**

`C:\Users\OKI\AppData\Local\AmericasLauncher\larp-main\crates\larp-gpu\src\pipeline\host.rs`

Le branchement du Geometry Shader d'émulation a été intégré dans la construction des pipelines graphiques.

La gestion est limitée aux topologies triangle dans le périmètre actuel.

## 3.6. Adaptation de l'émetteur de shaders

**Fichier complet indiqué dans le rapport :**

`C:\Users\OKI\AppData\Local\AmericasLauncher\larp-main\crates\larp-shader\src\emit\host.rs`

L'émetteur de shaders a été adapté pour prendre en compte le chemin de validation et d'émission hors ligne du fallback.

## 3.7. Clé de cache des shaders

**Fichier complet :**

`C:\Users\OKI\AppData\Local\AmericasLauncher\larp-main\crates\larp-gpu\src\shader_cache.rs`

La clé de cache inclut désormais l'état de prise en charge des barycentriques.

Une révision liée à `barycentrics_emulation` permet d'éviter de réutiliser des shaders mis en cache dans un contexte incompatible.

---

# 4. Arborescence complète des fichiers connus

**Racine du dépôt :**

`C:\Users\OKI\AppData\Local\AmericasLauncher\larp-main\`

```text
larp-main/
│
├── bin/
│   ├── larp.exe
│   └── launch.ps1
│
├── crates/
│   │
│   ├── larp-gpu/
│   │   └── src/
│   │       ├── host.rs
│   │       ├── shader_cache.rs
│   │       └── pipeline/
│   │           └── host.rs
│   │
│   └── larp-shader/
│       └── src/
│           └── emit/
│               ├── amdgen.rs
│               ├── lower.rs
│               ├── bary.rs
│               └── host.rs
│
├── target/
│   └── release/
│       └── larp.exe
│
└── logs/
    ├── play.log
    ├── system.log
    └── play.log.err (absent lors du dernier contrôle)
```

## Liste des fichiers modifiés ou ajoutés

| Fichier | Type | Fonction |
|---|---|---|
| `crates/larp-shader/src/emit/amdgen.rs` | Modifié | Correctif heap-index RDNA 1 / RDNA 2 |
| `crates/larp-shader/src/emit/lower.rs` | Modifié | Fallback barycentrique et sémantiques synthétiques |
| `crates/larp-shader/src/emit/bary.rs` | Ajouté | Geometry Shader d'émulation |
| `crates/larp-gpu/src/host.rs` | Modifié | Détection des capacités GPU |
| `crates/larp-gpu/src/pipeline/host.rs` | Modifié | Intégration du Geometry Shader |
| `crates/larp-shader/src/emit/host.rs` | Modifié | Adaptation de l'émission et validation |
| `crates/larp-gpu/src/shader_cache.rs` | Modifié | Révision de la clé de cache |

**Important :** cette arborescence répertorie les fichiers connus grâce aux informations de travail. Elle ne constitue pas un inventaire exhaustif de tous les fichiers du dépôt. Un inventaire réel doit être généré depuis la racine du projet.

---

# 5. Résultats des validations techniques

## 5.1. Validation hors ligne

Résultats rapportés après intégration du fallback :

| Test | Résultat |
|---|---:|
| VS+PS émis/validés comme natifs | 14 247 / 14 183 |
| PS refusés | 445 / 454 |
| Erreurs de signature préexistantes | 9 |
| Rejets d'interpolation | 0 |

Le fallback passe les contrôles d'interpolation rapportés, mais des refus de shaders pixel et des erreurs de signature subsistent.

## 5.2. Tests sur RX 5700 XT

Un corpus de 771 shaders a été testé.

**Résultats rapportés :**

- 706 pipelines VS+PS créés, contre 252 auparavant.
- 686 validés par `dxil.dll`.
- 549 paires réelles refusées transformées en pipelines créés.
- Aucune erreur Geometry Shader rapportée sur ces créations.
- 45 tests unitaires `larp-shader` réussis sur 45.

## 5.3. Tests en jeu

Deux lancements en mode Series S avec `-skipToIIS` ont été rapportés.

**Résultats :**

- 0 refus de pipeline graphique dans les runs concernés, contre 1 272 auparavant.
- Environ 647 à 750 draws par frame.
- Aucun avertissement Geometry Shader barycentrique rapporté.

Ces résultats démontrent une amélioration importante de la création des pipelines graphiques, mais ne prouvent pas encore que le monde 3D est correctement rendu.

---

# 6. Problème découvert : binaire distribué obsolète

Lors du premier lancement après les modifications, le binaire distribué :

`C:\Users\OKI\AppData\Local\AmericasLauncher\larp-main\bin\larp.exe`

ne contenait pas le fallback barycentrique compilé.

Le binaire fraîchement compilé se trouvait ici :

`C:\Users\OKI\AppData\Local\AmericasLauncher\larp-main\target\release\larp.exe`

La cause identifiée était une désynchronisation entre le binaire Release compilé et le binaire réellement utilisé au lancement.

**Correctif appliqué :** copie du binaire Release vers `bin\larp.exe`.

Le binaire distribué mis à jour faisait 14 163 456 octets et contenait la chaîne de diagnostic `host device: barycentrics`.

---

# 7. Résultats après synchronisation du binaire

Au deuxième lancement avec le binaire mis à jour :

- Le fallback barycentrique est confirmé actif.
- Le journal indique `barycentrics_supported=false`.
- Les refus sont passés de 1 336 à 64.
- Les erreurs `E_INVALIDARG` sont passées de 1 336 à 64.
- Les Mesh Shaders sont indiqués comme non pris en charge.
- Les Depth Bounds sont indiqués comme pris en charge.

**Exemple de refus restant :**

```text
host pipeline: refused error=Paramètre incorrect. (0x80070057)
```

**Shaders concernés :**

- Vertex : `be6991243d260649`
- Pixel : `255ae9814dd7963a`

---

# 8. Problèmes encore ouverts

## 8.1. Refus de pipelines restants

64 refus `E_INVALIDARG` restent à analyser.

Il faut les répartir entre :

- Pipelines Compute.
- Pipelines graphiques.
- Autres types de pipelines.

Les identifiants des shaders concernés doivent être rapprochés des journaux et des paramètres de création de pipeline.

## 8.2. Rendu visuel incorrect

Un visuel est apparu, mais il ne correspond pas correctement au rendu attendu de GTA VI.

Des éléments des personnages, notamment les cheveux et les poils, apparaissent, mais le rendu global reste incohérent.

**Points techniques à vérifier :**

- L'ordre des sommets et le sommet provoking.
- Le mapping des coordonnées barycentriques.
- L'interpolation perspective.
- L'interpolation linéaire.
- Les attributs dupliqués par le Geometry Shader.
- Les sémantiques synthétiques.
- La compatibilité des shaders vertex et pixel concernés.

Il ne faut pas déclarer le rendu 3D fonctionnel tant que ce problème visuel n'est pas résolu et validé.

## 8.3. Mesh Shaders et Ray Tracing

Les limitations matérielles suivantes restent distinctes du fallback barycentrique :

- 29 753 pipelines Mesh refusés, car la RX 5700 XT RDNA 1 ne prend pas en charge les Mesh Shaders.
- 64 refus Compute rapportés dans le diagnostic global, à analyser précisément.
- Certains chemins liés aux Ray Queries et au DXR ne sont pas pris en charge nativement par la configuration.

Ces fonctionnalités sont hors du périmètre immédiat de la phase 1.

Aucun remplacement Compute, contournement Mesh ou émulation complète du Ray Tracing ne doit être ajouté sans autorisation explicite.

---

# 9. Éléments de lancement et de distribution

## 9.1. Projet principal

```text
C:\Users\OKI\AppData\Local\AmericasLauncher\larp-main\
│
├── bin\
│   ├── larp.exe
│   └── launch.ps1
│
├── target\
│   └── release\
│       └── larp.exe
│
└── logs\
    ├── play.log
    └── system.log
```

## 9.2. Répertoire de distribution

**Chemin :**

`C:\Users\OKI\AppData\Local\AmericasLauncher\Larp-Adm-Rx-Fix-not-word\dist\`

Ce répertoire est destiné à contenir :

- Les scripts CNF.
- Le binaire LARP.
- Les fichiers de configuration.
- Les journaux.
- `BUILD.txt`.
- Le lanceur DEBUG `Lancer-SeriesS-DEBUG.bat`.

La création et la validation du lanceur DEBUG ne doivent pas être confondues avec la résolution des problèmes du pipeline graphique.

## 9.3. Exécutable du jeu

```text
C:\Grand Theft Auto VI\game\game_scarlett_master.exe
```

**Mode de lancement :** Xbox Series S.

---

# 10. Périmètre et restrictions

Le travail doit respecter les décisions suivantes :

1. La phase 1 reste limitée au fallback barycentrique VS+PS.
2. Pas d'émulation complète `LARPBARY/LARPP0/LARPP1/LARPP2/GS bary` sans autorisation explicite.
3. Pas de remplacement ou de suppression arbitraire de shaders Compute.
4. Pas de contournement des Mesh Shaders ou du Ray Tracing sans autorisation.
5. Ne pas supprimer les erreurs pour faire artificiellement baisser les compteurs.
6. Corriger la cause technique dans le code source.
7. Ne pas modifier plusieurs éléments simultanément sans identifier leur rôle.
8. Ne pas réutiliser d'anciens journaux pour valider un lancement DEBUG.
9. Toute validation doit utiliser les logs produits par le lancement DEBUG concerné.
10. Ne pas prétendre que le monde 3D fonctionne correctement sans preuve visuelle.
11. Pas de phase 2 ni de modification supplémentaire sans autorisation explicite.

---

# 11. Prochaines étapes

Ordre de travail recommandé :

1. Terminer l'analyse des 64 refus restants à partir des logs du dernier lancement.
2. Identifier les shaders et les paramètres de pipeline qui provoquent les refus.
3. Diagnostiquer le rendu visuel incohérent, en priorité les interpolations barycentriques des cheveux et des personnages.
4. Vérifier le fonctionnement réel du Geometry Shader d'émulation dans le périmètre autorisé.
5. Créer et valider `dist\Lancer-SeriesS-DEBUG.bat`.
6. Recompiler en Release après chaque correction autorisée.
7. Resynchroniser le binaire distribué avec le binaire compilé.
8. Effectuer un nouveau lancement DEBUG et analyser exclusivement les nouveaux logs.
9. Préparer un nouveau build complet.
10. Produire un bilan final séparant les corrections démontrées des problèmes encore ouverts.

---

# 12. Conclusion

Le projet a franchi une étape importante :

- Le correctif heap-index RDNA 1 / RDNA 2 a été intégré.
- Le fallback barycentrique VS+PS a été ajouté.
- Le module Geometry Shader d'émulation a été créé.
- La détection des capacités GPU a été intégrée.
- La construction des pipelines graphiques a été adaptée.
- La clé de cache tient compte de l'état barycentrique.
- Le binaire distribué a été resynchronisé avec la compilation Release.
- Les refus de pipelines sont passés de 1 336 à 64 lors du deuxième lancement.

Les tests techniques montrent une amélioration réelle de la création des pipelines VS+PS.

Cependant, le rendu visuel reste incorrect et les 64 refus restants ne sont pas encore expliqués.

La mission ne peut donc pas être considérée comme terminée.

**Priorité absolue :** corriger le pipeline graphique et l'interpolation pour obtenir un rendu 3D GTA VI cohérent sur RX 5700 XT en mode Series S, sans masquer les erreurs ni sortir du périmètre autorisé.

---

**RDNA-1-2-Compatibility-Project-GTA-6**

Projet communautaire — `okigamer25`

Projet expérimental, évolutif et ouvert aux contributions techniques.