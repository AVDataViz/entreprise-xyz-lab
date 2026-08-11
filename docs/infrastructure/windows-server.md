# Windows Server

## 1. Rôle dans le lab

Windows Server constitue la plateforme serveur de l'environnement
d'entreprise simulé.

Il héberge les rôles et services Windows nécessaires à l'infrastructure.

## 2. Serveur

| Élément | Valeur |
|---|---|
| Nom | `SRV-AD01` |
| OS | Windows Server 2022 Standard Evaluation |
| Architecture | x64 |
| Environnement | Machine virtuelle VirtualBox |

## 3. Configuration réseau

| Élément | Valeur |
|---|---|
| Interface LAB | Intel(R) PRO/1000 MT Desktop Adapter |
| IPv4 | `192.168.56.10` |
| Masque | `255.255.255.0` |
| DHCP | Désactivé |
| DNS | `127.0.0.1` |

L'adresse IP du serveur est statique afin de garantir la stabilité des
services d'infrastructure.

## 4. Configuration système

- Nom du serveur : `SRV-AD01`
- Configuration réseau statique
- Serveur intégré au réseau LAB
- Accès Internet désactivé sur le réseau LAB

## 5. État

- Windows Server 2022 installé
- Serveur renommé `SRV-AD01`
- Configuration réseau réalisée
- Serveur opérationnel
- Prêt à héberger les rôles d'infrastructure
