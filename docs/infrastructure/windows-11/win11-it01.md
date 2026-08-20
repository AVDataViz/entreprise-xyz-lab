# WIN11-IT01

## Rôle

Poste Windows 11 du service IT / Helpdesk.

## Configuration

| Élément | Valeur |
|---|---|
| Système | Windows 11 Pro |
| Nom | `WIN11-IT01` |
| Domaine | `networkxyz.local` |
| Hyperviseur | VirtualBox |
| Réseau | `vboxnet0 / Host-Only` |

## Réseau

| Élément | Valeur |
|---|---|
| IPv4 | `192.168.56.100` |
| Masque | `255.255.255.0` |
| DNS | `192.168.56.10` |
| Contrôleur de domaine | `SRV-AD01` |

### Vérification

```powershell
ipconfig
ping 192.168.56.10
```
