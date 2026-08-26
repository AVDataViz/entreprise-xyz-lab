# PowerShell

## Objectif

Utiliser PowerShell pour effectuer des contrôles et diagnostics courants dans l'infrastructure NetworkXYZ.

---

## Commandes fondamentales

Quelques commandes utilisées dans le Lab :

```powershell
Get-Service
Get-ComputerInfo
Get-NetIPConfiguration
Get-Volume
```

PowerShell permet de récupérer des objets, de les filtrer et de les transformer.

---

## Pipeline

Le pipeline `|` permet de transmettre le résultat d'une commande à une autre.

Exemple :

```powershell
Get-Service |
Where-Object Status -eq "Running"
```

---

## Variables

Une variable permet de conserver un résultat pour le réutiliser.

```powershell
$Services = Get-Service
```

---

## Objets

PowerShell manipule des objets et leurs propriétés.

Pour examiner les propriétés et méthodes disponibles :

```powershell
Get-Service -Name DNS | Get-Member
```

---

## Filtrage et transformation

Commandes utilisées :

```powershell
Where-Object
Select-Object
ForEach-Object
```

Exemple :

```powershell
Get-Service |
Where-Object Status -eq "Running" |
Select-Object Name,Status
```

---

## PSCustomObject

`PSCustomObject` permet de construire une sortie structurée adaptée au diagnostic.

Exemple :

```powershell
[PSCustomObject]@{
    Service   = $_.Name
    Etat      = $_.Status
    Diagnostic = "OK"
}
```

---

## Active Directory

Module utilisé :

```powershell
Import-Module ActiveDirectory
```

Commandes pratiquées :

```powershell
Get-ADUser -Filter *
Get-ADGroup -Filter *
Get-ADGroupMember "GG-Share-RH"
Search-ADAccount -AccountDisabled
Get-ADComputer -Filter *
```

Objectif : effectuer des contrôles simples sur les utilisateurs, groupes et ordinateurs du domaine.

---

## Réseau

Commandes pratiquées :

```powershell
Get-NetIPConfiguration
Test-Connection
Resolve-DnsName
Test-NetConnection
Test-Path
```

Ces commandes permettent notamment de contrôler la configuration IP, la résolution DNS et la connectivité.

---

## SMB / NTFS

Commandes pratiquées :

```powershell
Get-SmbShare
Get-SmbShareAccess
Get-Acl
```

Elles permettent de contrôler les partages réseau, les permissions SMB et les ACL NTFS.

---

## Paramètres

Un script PowerShell peut recevoir des paramètres.

Exemple :

```powershell
param(
    [Parameter(Mandatory)]
    [string]$SamAccountName
)
```

Cela permet d'éviter de coder directement certaines valeurs dans un script.

---

## Gestion des erreurs

PowerShell permet de gérer certaines erreurs avec :

```powershell
try {
    # opération
}
catch {
    # traitement de l'erreur
}
```

Objectif : détecter une erreur et produire un message exploitable plutôt que laisser le script échouer sans traitement.

---

## Journalisation

`Start-Transcript` permet d'enregistrer une session PowerShell dans un fichier.

```powershell
Start-Transcript -Path "C:\Lab\Logs\powershell-test.log"

# executer des commandes..

Stop-Transcript
```

La journalisation permet de conserver une trace des commandes et résultats d'une intervention.

---

## Get-LabStatus.ps1

Premier script de diagnostic du Lab :

```text
scripts/Get-LabStatus.ps1
```

Le script contrôle notamment :

* identité du serveur ;
* version Windows ;
* services critiques ;
* configuration réseau ;
* DNS ;
* Active Directory ;
* partages SMB ;
* permissions SMB ;
* ACL NTFS ;
* espace disque.

Le script produit une sortie lisible permettant d'identifier rapidement une anomalie.

---

## Scénario Helpdesk

Scénario réalisé :

```text
Ticket
 ↓
Service DNS arrêté
 ↓
Get-LabStatus.ps1
 ↓
Identification de l'ALERTE
 ↓
Correction manuelle
 ↓
Contrôle
 ↓
Validation
```

Le script intervient principalement dans le **diagnostic**.

La correction reste sous le contrôle du technicien.

---

## Niveau atteint

PowerShell est utilisé ici comme outil de diagnostic et d'automatisation légère pour le support IT.

Objectif :

-> Savoir comprendre, exécuter, modifier et écrire de petits scripts PowerShell utiles au diagnostic Helpdesk.



