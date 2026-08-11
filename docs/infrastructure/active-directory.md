# Active Directory

## 1. Rôle dans le lab

Active Directory Domain Services (AD DS) fournit le service d'annuaire
centralisé de l'environnement Windows de l'Entreprise XYZ.

Il permet notamment de gérer les utilisateurs, groupes, ordinateurs,
l'authentification et les stratégies de sécurité.

## 2. Domaine

| Élément | Valeur |
|---|---|
| Domaine | `networkxyz.local` |
| NetBIOS | `NETWORKXYZ` |
| Forêt | `networkxyz.local` |
| Niveau fonctionnel forêt | Windows Server 2016 |
| Niveau fonctionnel domaine | Windows Server 2016 |

## 3. Contrôleur de domaine

| Élément | Valeur |
|---|---|
| Nom | `SRV-AD01` |
| IPv4 | `192.168.56.10` |
| Rôle | Contrôleur de domaine |
| Catalogue global | Oui |

## 4. Services

- Active Directory Domain Services
- DNS Server
- DNS intégré à Active Directory
- SYSVOL
- NETLOGON

## 5. Validation

La promotion de `SRV-AD01` en contrôleur de domaine a été réalisée
avec succès.

Vérifications effectuées :

- `Advertising` : réussi
- `SysVolCheck` : réussi
- `NetLogons` : réussi
- `Replications` : réussi
- `partitions AD` : réussies
- `LocatorCheck` : réussi
- `Intersite` : réussi

`dcdiag /q` signale actuellement uniquement un événement `DFSREvent`.
Aucun problème fonctionnel AD/SYSVOL n'est actuellement constaté.
