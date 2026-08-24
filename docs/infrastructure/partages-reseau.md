# Partages réseau

## Rôle

Partages SMB du serveur `SRV-AD01` permettant de centraliser les ressources réseau de l'entreprise.

## Fonctionnement

Les dossiers sont accessibles sur le réseau grâce à **SMB** (*Server Message Block*), le protocole utilisé par Windows pour partager des fichiers et dossiers.

Les autorisations sont contrôlées à deux niveaux :

- **SMB** : contrôle l'accès au partage réseau.
- **NTFS** : contrôle les droits sur les fichiers et dossiers.
- **ACL** (*Access Control List*) : liste des autorisations appliquées à un fichier ou un dossier.

Le laboratoire utilise les **groupes Active Directory (AD)** pour attribuer les droits plutôt que de gérer les utilisateurs individuellement.

```text
Utilisateur
    ↓
Groupe AD
    ↓
Permission SMB
    ↓
Permission NTFS
    ↓
Fichier / dossier
```

## Configuration

| **Élément** | **Valeur** |
|---|---|
| Serveur | `SRV-AD01` |
| Protocole | SMB |
| Répertoire racine | `C:\Shares` |
| Partage commun | `\\SRV-AD01\Commun` |
| Partage IT | `\\SRV-AD01\IT` |
| Partage RH | `\\SRV-AD01\RH` |

## Groupes AD

| **Groupe** | **Membres** |
|---|---|
| `GG-Share-Commun` | `IT-User01`, `RH-User01` |
| `GG-Share-IT` | `IT-User01` |
| `GG-Share-RH` | `RH-User01` |

Les groupes sont situés dans :

```text
OU=Groups,OU=Lab
```

