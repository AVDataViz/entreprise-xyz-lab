# Windows 11

## Rôle

Les postes Windows 11 constituent les postes clients du domaine `networkxyz.local`.

Le Home Lab distingue deux profils de postes afin de reproduire un environnement d'entreprise avec des besoins et des niveaux de restriction différents :

- **WIN11-IT01** : poste destiné au support informatique / HelpDesk.
- **WIN11-RH01** : poste destiné à un utilisateur du service Ressources Humaines.

Cette séparation permet de tester des politiques GPO adaptées au rôle du poste et de simuler des scénarios de support réalistes.

## Choix de Windows 11 Pro

Les postes utilisent **Windows 11 Pro** plutôt que Windows 11 Home.

Windows 11 Pro est adapté au laboratoire car il permet notamment :

- l'intégration à un domaine Active Directory ;
- l'application de stratégies de groupe (GPO) ;
- la gestion centralisée des postes ;
- l'utilisation des fonctionnalités d'administration nécessaires aux scénarios HelpDesk.

## Organisation des postes

| Poste | Service | Profil | OU |
|---|---|---|---|
| `WIN11-IT01` | IT / HelpDesk | Support informatique | `OU=Computers,OU=Lab` |
| `WIN11-RH01` | RH | Utilisateur standard | `OU=Computers,OU=Lab` |

Les utilisateurs sont également séparés dans l'Active Directory :

- `IT-User01` → utilisateur HelpDesk ;
- utilisateur RH → profil utilisateur standard.

Cette distinction permet de tester séparément les droits, les GPO et les scénarios de dépannage.

## Configuration de référence

| Paramètre | Valeur |
|---|---|
| Système | Windows 11 Pro 64 bits |
| Domaine | `networkxyz.local` |
| DNS | `192.168.56.10` |
| Réseau | `192.168.56.0/24` |
| Hyperviseur | Oracle VirtualBox |
| vCPU | 4 |
| Mémoire | 6 Go |
| Réseau VirtualBox | `vboxnet0` |
| GPO principales | Workstations-Baseline / Workstations-Security |

Les paramètres matériels sont dimensionnés pour le Home Lab et peuvent être adaptés selon les ressources disponibles.

## Validation

Vérifier l'appartenance au domaine :

```powershell
(Get-CimInstance Win32_ComputerSystem) | Select-Object Name,Domain,PartOfDomain
```
## Notes 

OU = unité d'organisation
CN = nom de l'objet
DC = composant du domaine

