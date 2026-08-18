# DHCP

## Rôle

DHCP (Dynamic Host Configuration Protocol) permet d'attribuer automatiquement aux postes clients les paramètres réseau nécessaires à leur fonctionnement.

Dans le Lab, le service DHCP est hébergé sur `SRV-AD01`, qui assure également les rôles Active Directory et DNS.

Le DHCP permet notamment de distribuer :

- une adresse IP ;
- un masque de sous-réseau ;
- un serveur DNS ;
- un nom de domaine ;
- une passerelle par défaut lorsque le réseau en possède une.

---

## Architecture

| Élément | Configuration |
|---|---|
| Serveur DHCP | `SRV-AD01` |
| Adresse IP du serveur | `192.168.56.10` |
| Domaine Active Directory | `networkxyz.local` |
| Réseau | `192.168.56.0/24` |
| Masque | `255.255.255.0` |
| Étendue DHCP | `LAB-IPv4` |
| Plage DHCP | `192.168.56.100` → `192.168.56.200` |
| Durée du bail | 8 jours |
| Serveur DNS distribué | `192.168.56.10` |
| Passerelle | Non configurée à ce stade |

---

## Répartition des adresses IP

Le réseau `192.168.56.0/24` est organisé afin de séparer les adresses statiques des adresses attribuées dynamiquement.

| Plage | Usage |
|---|---|
| `192.168.56.2` → `192.168.56.9` | Équipements d'infrastructure futurs |
| `192.168.56.10` | `SRV-AD01` — IP statique |
| `192.168.56.11` → `192.168.56.99` | Adresses statiques disponibles |
| `192.168.56.100` → `192.168.56.200` | Plage DHCP |
| `192.168.56.201` → `192.168.56.254` | Autres usages futurs |

La plage DHCP ne doit pas entrer en conflit avec les adresses statiques utilisées par l'infrastructure.

---

## Installation

Le rôle **Serveur DHCP** a été installé sur `SRV-AD01`.

Vérification du service :


par :

```powershell
Get-Service DHCPServer
```
