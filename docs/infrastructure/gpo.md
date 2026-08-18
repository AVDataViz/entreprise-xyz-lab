# GPO

## Rôle

Les stratégies de groupe (GPO — Group Policy Object) permettent de configurer et de contrôler centralement les postes et les utilisateurs d'un domaine Active Directory.

Dans le Lab, les GPO sont utilisées pour reproduire un socle PME crédible et préparer les futurs scénarios de support Helpdesk N1.

Elles permettent notamment de centraliser :

- des paramètres système ;
- des paramètres utilisateur ;
- des paramètres de sécurité ;
- des restrictions ;
- des comportements Windows ;
- des configurations destinées au diagnostic Helpdesk.

---

## Architecture

| **Élément**              | **Configuration**                     |
| ------------------------ | ------------------------------------- |
| Domaine Active Directory | `networkxyz.local`                    |
| OU principale            | `Lab`                                 |
| OU postes                | `Lab\Computers`                       |
| OU utilisateurs          | `Lab\Users`                           |
| OU groupes               | `Lab\Groups`                          |
| OU serveurs              | `Lab\Servers`                         |
| GPO postes               | `GPO-Workstations-Baseline`           |
| GPO sécurité             | `GPO-Workstations-Security`           |
| GPO utilisateurs         | `GPO-Users-Baseline`                  |
| GPO Helpdesk             | `GPO-Helpdesk-Lab`                    |

---

## Répartition des GPO

Les GPO sont séparées selon leur périmètre afin d'éviter une stratégie unique regroupant des fonctions différentes.

| **GPO**                     | **Usage**                              |
| --------------------------- | -------------------------------------- |
| `GPO-Workstations-Baseline` | Configuration commune des postes      |
| `GPO-Workstations-Security` | Sécurité des postes Windows            |
| `GPO-Users-Baseline`        | Configuration commune des utilisateurs |
| `GPO-Helpdesk-Lab`           | Futurs scénarios de dépannage          |

`GPO-Workstations-Baseline` et `GPO-Workstations-Security` sont liées à `Lab\Computers`.

`GPO-Users-Baseline` est liée à `Lab\Users`.

`GPO-Helpdesk-Lab` existe mais n'est pas encore liée à une OU. Elle sera utilisée ultérieurement selon les scénarios Helpdesk.

---

## Configuration

### GPO-Workstations-Baseline

Toujours attendre le réseau lors du démarrage de l'ordinateur et de l'ouverture de session.

Cette configuration permet au poste d'attendre la disponibilité du réseau avant de poursuivre le démarrage et l'ouverture de session, ce qui est pertinent dans un environnement Active Directory où l'application des stratégies dépend notamment de la connectivité au domaine.

### GPO-Workstations-Security

Le pare-feu Windows Defender est activé pour le profil Domaine.

Les profils Privé et Public restent non configurés à ce stade.

### GPO-Users-Baseline

La configuration de l'écran de veille est appliquée aux utilisateurs :

- écran de veille activé ;
- délai configuré à 600 secondes ;
- protection par mot de passe activée.

### GPO-Helpdesk-Lab

Un premier paramètre de restriction utilisateur est configuré :

**Supprimer et empêcher l'accès aux commandes Arrêter, Redémarrer, Veille et Veille prolongée**.

Cette GPO reste volontairement non liée à une OU.

---

## Vérification

Vérification des GPO :

```Get-GPO -All |
Where-Object DisplayName -in @(
    "GPO-Workstations-Baseline",
    "GPO-Workstations-Security",
    "GPO-Users-Baseline",
    "GPO-Helpdesk-Lab"
) |
Select-Object DisplayName,GpoStatus```
