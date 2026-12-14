# AfterBot 1899

Bot Discord du serveur RP Red Dead **After Story 1899** : modération, whitelist, tickets et logs complets.

## Lancer le bot en local

1. Installer [Node.js](https://nodejs.org) 20.12 ou plus récent.
2. Copier `.env.example` en `.env`, remplir les IDs et coller le token après `DISCORD_TOKEN=`.
   Le fichier `.env` n'est jamais envoyé sur GitHub (il est dans `.gitignore`).
3. Dans ce dossier :
   ```
   npm install
   npm start
   ```

Au démarrage, le bot enregistre ses commandes sur le serveur et envoie le panel des tickets s'il n'est pas déjà dans le salon.

## Commandes

| Commande | Accès par défaut | Rôle |
| --- | --- | --- |
| `/mute membre duree raison` | Exclure temporairement | Timeout Discord (10m, 2h, 7j, 28 jours max) |
| `/unmute membre [raison]` | Exclure temporairement | Retire le timeout |
| `/kick membre raison` | Expulser des membres | Expulse |
| `/ban membre raison [effacer_messages]` | Bannir des membres | Bannit |
| `/unban identifiant raison` | Bannir des membres | Lève le ban |
| `/wl joueur decision [type] [parrain] [informations]` | Staff à partir de recruteur | Annonce le résultat dans le salon whitelist, envoie le détail en MP et dans les logs |

L'accès aux commandes se règle dans **Paramètres du serveur > Intégrations > AfterBot 1899**.
Le bot refuse toujours de sanctionner un membre de rang égal ou supérieur à celui du staff.

## Parcours d'arrivée

- À l'arrivée sur le serveur, le joueur reçoit le rôle **arrivant**.
- S'il entre dans un des vocaux d'oral (`ORAL_VOICE_CHANNEL_IDS`) avec le rôle arrivant : arrivant retiré, **oral en cours** ajouté.
- Quand il quitte ces vocaux : oral en cours retiré, arrivant rendu (sauf s'il a déjà le rôle whitelist).
- Le rôle du bot doit être au-dessus de ces rôles.

## Tickets

- Panel avec menu de 8 motifs, chaque motif a son propre formulaire.
- Un seul ticket ouvert par joueur. Le joueur ne peut pas fermer son ticket.
- Tout le staff voit les tickets et peut les **prendre en charge**.
- À partir de modérateur : **mettre en attente** (le joueur ne peut plus écrire), **rouvrir**, **fermer** (déplacé dans la catégorie des tickets fermés, transcript dans les logs et en MP), puis **supprimer**.

## Logs

Tous les logs partent dans `LOG_CHANNEL_ID`, en embed rouge foncé, heure de Paris : messages supprimés ou modifiés, arrivées et départs, rôles, pseudos, salons, permissions, vocal, invitations, sanctions, commandes, whitelist et tickets.

## Hébergement sur Render

Créer un **Background Worker** (un service web gratuit s'endort et couperait le bot) :
- Build command : `npm install`
- Start command : `npm start`
- Recopier chaque ligne du `.env` dans **Environment**.
