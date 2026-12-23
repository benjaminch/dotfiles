# Aide-mémoire quotidien

Raccourcis et commandes tirés de ces dotfiles. `⌥` = Option/Alt, `⇧` = Shift, `⌃` = Control, `⌘` = Command. Une virgule sépare des touches à presser successivement ; `+` indique des touches simultanées. Sur un clavier AZERTY, certains symboles peuvent nécessiter une touche supplémentaire.

## À retenir en premier

| Besoin | Raccourci ou commande |
| --- | --- |
| Changer d'espace AeroSpace | `⌃ + ⌥ + 1` à `⌃ + ⌥ + 9` ; `⌃ + ⌥ + 0` pour le 10 |
| Déplacer une fenêtre dans un espace | `⌃ + ⌥ + ⇧ + numéro` |
| Remettre les fenêtres côte à côte | `⌃ + ⌥ + E` |
| Chercher une ancienne commande | `⌃ + R` avec Atuin |
| Aller dans un dossier fréquent | `z fragment` ou `zi` |
| Chercher un alias | `sq`, puis choisir une proposition |
| Créer un panneau Zellij à droite | `⌥ + ⇧ + P`, puis `r` |
| Chercher un symbole dans le projet sous Neovim | `Espace`, puis `s`, `S` |
| Voir les changements Git | `git d` ou `git dc` pour les changements indexés |

## AeroSpace : fenêtres et espaces

Les fenêtres se placent en mosaïque par défaut. Les règles envoient Slack sur l'espace 1, Firefox sur le 2, Ghostty et WezTerm sur le 3, IntelliJ et T3 Code sur le 4, VS Code et Codex sur le 5. Une fenêtre peut ensuite être déplacée manuellement.

| Touches | Action |
| --- | --- |
| `⌃ + ⌥ + 1` à `9`, `⌃ + ⌥ + 0` | Aller à l'espace 1–9 ou 10 |
| `⌃ + ⌥ + ⇧ + 1` à `9`, `⌃ + ⌥ + ⇧ + 0` | Envoyer la fenêtre active à l'espace choisi |
| `⌃ + ⌥ + Tab` | Revenir à l'espace précédent |
| `⌃ + ⌥ + ⇧ + Tab` | Déplacer l'espace actif vers l'écran suivant |
| `⌃ + ⌥ + J / K / L / ;` | Focus à gauche / en bas / en haut / à droite |
| `⌃ + ⌥ + ⇧ + J / K / L / ;` | Déplacer la fenêtre dans ces directions |
| `⌃ + ⌥ + H` / `⌃ + ⌥ + V` | Préparer une séparation horizontale / verticale |
| `⌃ + ⌥ + E` | Mosaïque ; alterne aussi son orientation |
| `⌃ + ⌥ + W` / `⌃ + ⌥ + S` | Accordéon horizontal / vertical |
| `⌃ + ⌥ + F` | Plein écran AeroSpace |
| `⌃ + ⌥ + ⇧ + Espace` | Faire flotter la fenêtre ou la remettre en mosaïque |
| `⌃ + ⌥ + R`, puis `H / J / K / L` | Mode redimensionnement : largeur − / hauteur − / hauteur + / largeur + |
| `Entrée` ou `Échap` en mode redimensionnement | Revenir au mode normal |
| `⌃ + ⌥ + ⇧ + C` | Recharger la configuration AeroSpace |
| `⌃ + ⌥ + Entrée` | Ouvrir une fenêtre de Terminal.app |

Une fenêtre flottante ou une boîte de dialogue peut rester au-dessus de la mosaïque. `⌃ + ⌥ + ⇧ + Espace` change le mode de la fenêtre sélectionnée.

## Zellij : panneaux, onglets et sessions

Lance `zellij` dans un terminal. Un **panneau** est une zone dans un onglet ; un **onglet** peut contenir plusieurs panneaux. Les séquences ci-dessous partent du mode normal. `Échap` quitte généralement un mode pour revenir au mode normal.

| Touches | Action |
| --- | --- |
| `⌥ + ⇧ + P`, puis `r` / `d` | Nouveau panneau à droite / en bas |
| `⌥ + ⇧ + P`, puis `n` | Nouveau panneau |
| `⌥ + ⇧ + P`, puis `h / j / k / l` | Choisir le panneau à gauche / en bas / en haut / à droite |
| `⌥ + ⇧ + P`, puis `f` | Agrandir le panneau actif ; recommencer pour revenir |
| `⌥ + ⇧ + P`, puis `x` | Fermer le panneau actif |
| `⌥ + ⇧ + P`, puis `c` | Renommer le panneau |
| `⌥ + ⇧ + P`, puis `w` / `e` | Afficher les panneaux flottants / basculer le panneau actif entre flottant et intégré |
| `⌥ + ⇧ + T`, puis `n` / `x` | Nouvel onglet / fermer l'onglet |
| `⌥ + ⇧ + T`, puis `1` à `9` | Aller à l'onglet choisi |
| `⌥ + ⇧ + T`, puis `h` / `l` | Onglet précédent / suivant |
| `⌥ + ⇧ + T`, puis `r` | Renommer l'onglet |
| `⌥ + ⇧ + T`, puis `s` | Activer ou désactiver la saisie synchronisée dans les panneaux de l'onglet |
| `⌥ + ⇧ + N`, puis `h / j / k / l` | Redimensionner dans une direction ; `+` / `-` pour agrandir / réduire |
| `⌥ + ⇧ + H`, puis `h / j / k / l` | Déplacer le panneau actif |
| `⌥ + ⇧ + S`, puis `s` | Chercher dans l'historique du panneau ; saisir le texte puis `Entrée` |
| En recherche : `n` / `p` | Résultat suivant / précédent |
| `⌥ + ⇧ + S`, puis `e` | Ouvrir l'historique du panneau dans Neovim |
| `⌥ + ⇧ + O`, puis `d` | Détacher la session sans l'arrêter |
| `⌥ + ⇧ + O`, puis `w` | Ouvrir le gestionnaire de sessions |
| `⌥ + ⇧ + G` | Verrouiller / déverrouiller les raccourcis Zellij |
| `⌥ + ⇧ + Q` | Quitter Zellij |

Depuis le shell : `zellij list-sessions` liste les sessions et `zellij attach NOM` rejoint une session. `⌃ + B` ouvre aussi le mode de commandes compatible tmux : par exemple `⌃ + B`, puis `%` crée un panneau à droite.

**Touches et terminal :** AeroSpace utilise `⌃ + ⌥` pour ses raccourcis ; Zellij conserve ses raccourcis `⌥`. Ghostty est configuré pour transmettre Option comme Alt, mais la disposition du clavier et le terminal peuvent influer sur les touches reçues.

## Shell : retrouver, naviguer, compléter

| Touche ou commande | Action |
| --- | --- |
| `⌃ + R` | Ouvrir la recherche d'historique Atuin ; saisir quelques mots |
| `Tab` | Compléter avec Zsh ; Lig propose aussi des suggestions au fil de la frappe |
| Dans Lig : `Tab` / `Entrée` / `Échap` | Parcourir / accepter / fermer les suggestions |
| `⌃ + Espace` | Activer ou masquer la fenêtre de suggestions Lig |
| `LIG_DISABLE=1 zsh` | Démarrer un shell sans Lig pour la session |
| `z dotf` | Aller dans un dossier fréquent correspondant à `dotf` |
| `zi` | Choisir interactivement un dossier connu de zoxide |
| `cd fragment` | Utilise aussi zoxide via ton alias `cd` |
| `sq` | Chercher un alias avec Sobriquet ; le choix est placé dans la ligne de commande |
| `sq stats` / `sq audit` | Consulter les statistiques / analyser les alias |
| `y` | Ouvrir Yazi ; en quittant, le shell rejoint le dossier sélectionné |
| `alias` | Afficher les alias actifs, y compris ceux chargés par les plugins |

Les rappels Sobriquet sont activés ; pour les couper dans le shell courant : `export SOBRIQUET_TIPS_ENABLE=0`. Les alias Qovery privés, s'ils existent sur la machine, sont chargés séparément et ne figurent pas dans ce dépôt.

### Outils en ligne de commande

Tes alias remplacent `ls` par `eza`, `cat` par `bat`, `grep` par `rg`, `du` par `dust`, `tree` par `broot` et `top` par `htop`. Les options ne sont pas toujours identiques aux commandes classiques ; utilise par exemple `command ls` pour contourner l'alias.

```bash
rg 'texte' .                 # rechercher du texte dans le projet
rg -n 'texte' chemin         # afficher aussi les numéros de ligne
fd 'nom'                     # chercher un fichier par son nom
bat fichier                  # lire un fichier avec coloration
eza -la                      # lister tous les fichiers en détail
dust                         # visualiser l'utilisation disque
```

## Git, Difftastic et Lazygit

| Commande | Action |
| --- | --- |
| `git st` / `git s` | État court avec branche / état court |
| `git br` / `git branches` | Branches locales / locales et distantes |
| `git co branche` / `git cob branche` | Changer de branche / créer et sélectionner une branche |
| `git a fichier` / `git aa` | Ajouter un fichier / toutes les modifications à l'index |
| `git d` / `git dc` / `git ds` | Diff non indexé / indexé (`dc` et `ds` sont équivalents) |
| `git cm 'message'` | Créer un commit signé avec ce message |
| `git ca` / `git can` | Modifier le dernier commit / conserver son message |
| `git l` / `git la` / `git lg` | Historique compact / toutes les branches / graphe détaillé |
| `git last` | Dernier commit et statistiques |
| `git unstage fichier` | Retirer un fichier de l'index sans supprimer ses modifications |
| `git sl` / `git sa` / `git ss` | Lister / appliquer / créer un stash |
| `git pl` / `git ps` | Pull / push |
| `git pf` | Push forcé avec `--force-with-lease` ; réécrit la branche distante |
| `git undo` | Annuler le dernier commit en gardant ses changements indexés |
| `git cleanup` | Supprimer les branches locales fusionnées, sauf les branches protégées par l'alias |

`git diff` utilise Difftastic. Pour le diff Git classique : `git diff --no-ext-diff`. Pour utiliser Difftastic avec d'autres commandes : `git show --ext-diff` ou `git log -p --ext-diff`.

Lance `lazygit` dans un dépôt. L'interface affiche les raccourcis disponibles selon le panneau actif ; `?` ouvre l'aide. Vérifie le panneau et la sélection avant toute action sur un fichier ou un commit.

## Neovim / LazyVim

`<leader>` est normalement `Espace` dans LazyVim. Les séquences ci-dessous sont définies dans ce dépôt ; les actions des plugins dépendent de leur chargement et du contexte. Dans Neovim, `:map` et l'aide affichée après `Espace` permettent de retrouver les autres raccourcis disponibles.

| Séquence en mode normal | Action |
| --- | --- |
| `Espace s S` | Chercher les symboles du workspace avec le LSP, ou les tags si nécessaire |
| `Espace g d` / `g D` | Diff du dépôt / diff avec la branche upstream |
| `Espace g F` / `g H` | Historique du fichier / de la branche dans Diffview |
| `Espace g q` | Fermer Diffview |
| `Espace d t` / `d c` | Ajouter ou retirer un breakpoint / continuer le débogage |
| `Espace d s` / `d u` / `d x` | Pas suivant / REPL / arrêter le débogueur |
| `Espace a c` / `a f` | Ouvrir ou fermer Codex / lui donner le focus |
| `Espace a r` / `a C` | Reprendre / continuer Codex |
| `Espace a b` | Ajouter le fichier courant au contexte Codex |
| `Espace a a` / `a d` | Accepter / refuser le diff Codex |
| Sélection visuelle, puis `Espace a s` | Envoyer la sélection à Codex |
| `Espace t H` | Lancer les tests des deux backends Helm dans le projet `helm-rs` |

Dans Go : `Espace g a j/m/e/y` ajoute respectivement les tags `json`, `mapstructure`, `env` ou `yaml` ; `Espace g i m` cherche les implémentations. Dans un `Cargo.toml`, `Espace r c u/a` met à jour une dépendance / toutes les dépendances ; `Espace r c U/A` les met à niveau. Les opérations sur les dépendances modifient les fichiers : relire le diff.

Dans les sélecteurs fzf-lua configurés pour fichiers et recherche, `⌃ + E` bascule les fichiers cachés et `⌃ + Y` les fichiers ignorés. Ta configuration inclut initialement les fichiers cachés et ignorés dans ces recherches ; cela peut produire beaucoup de résultats.

## Ghostty et tmux

Dans Ghostty, sélectionner du texte le copie dans le presse-papiers. La configuration ne démarre pas automatiquement Zellij : lance `zellij` quand tu en as besoin.

Si tu utilises tmux plutôt que Zellij, sa configuration prévoit `⌥ + flèches` pour changer de panneau, puis, après le préfixe tmux, `"` pour un panneau en bas, `%` pour un panneau à droite, `c` pour une nouvelle fenêtre et `r` pour recharger la configuration. En mode copie vi : `v` commence une sélection, `y` copie et `r` active la sélection rectangulaire. La configuration du dépôt est déployée vers `~/.tmux` : assure-toi que ton installation de tmux la charge avant de compter sur ces raccourcis.

## Mettre à jour ce mémo

Sources principales : [AeroSpace](aerospace), [Zellij](zellij/config.kdl), [shell](zshrc_aliases), [Git](gitconfig), [Neovim](nvim/lua/config/keymaps.lua). Après une modification de configuration : `dotter deploy`, puis recharge l'outil concerné ou ouvre une nouvelle session. Les configurations privées et les raccourcis par défaut des plugins peuvent différer selon la machine et la version.
