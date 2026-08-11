# DNS

## Rôle

Le serveur DNS du lab est hébergé sur le contrôleur de domaine **SRV-AD01**.

Il assure la résolution de noms nécessaire au fonctionnement d'Active Directory.

| Élément | Valeur |
|---|---|
| Serveur | `SRV-AD01` |
| Adresse IPv4 | `192.168.56.10` |
| Domaine | `networkxyz.local` |
| Service | DNS Server |
| Intégration AD | Oui |
| Réseau | LAB isolé |

## Installation

Le rôle **Serveur DNS** a été installé automatiquement avec le rôle **Services AD DS** lors de la promotion de `SRV-AD01` en contrôleur de domaine.

Le service est actif :

Powershell:
`Get-Service DNS`
