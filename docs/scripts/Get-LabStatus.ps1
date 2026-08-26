# ==========================================
# Get-LabStatus.ps1
# NetworkXYZ - Diagnostic SRV-AD01
# Version 4
# ==========================================


# ------------------------------------------
# IDENTITE SERVEUR
# ------------------------------------------

$Computer = Get-ComputerInfo |
    Select-Object CsName,WindowsProductName,WindowsVersion

Write-Host ""
Write-Host "=== IDENTITE SERVEUR ==="
Write-Host ""

$Computer | Format-Table -AutoSize



# ------------------------------------------
# SERVICES CRITIQUES
# ------------------------------------------

$CriticalServices = @(
    "DNS"
    "DHCPServer"
    "NTDS"
    "Netlogon"
    "LanmanServer"
    "W32Time"
)

$Services = Get-Service -Name $CriticalServices

$ServiceReport = $Services |
ForEach-Object {
    [PSCustomObject]@{
        Service        = $_.Name
        Etat           = $_.Status
        Demarrage      = $_.StartType
        EtatDiagnostic = if ($_.Status -eq "Running") {
            "OK"
        }
        else {
            "ALERTE"
        }
    }
}

Write-Host ""
Write-Host "=== SERVICES CRITIQUES ==="
Write-Host ""

$ServiceReport | Format-Table -AutoSize


# ------------------------------------------
# RESEAU
# ------------------------------------------

$Network = Get-NetIPConfiguration

$NetworkReport = [PSCustomObject]@{
    IPv4       = $Network.IPv4Address.IPAddress
    DNS        = $Network.DNSServer.ServerAddresses -join ", "
    Passerelle = if ($Network.IPv4DefaultGateway) {
        $Network.IPv4DefaultGateway.NextHop
    }
    else {
        "Aucune"
    }
}

Write-Host ""
Write-Host "=== CONFIGURATION RESEAU ==="
Write-Host ""

$NetworkReport | Format-Table -AutoSize


# ------------------------------------------
# DNS
# ------------------------------------------

$DnsTest = Resolve-DnsName "SRV-AD01.networkxyz.local" -Type A

$DnsReport = [PSCustomObject]@{
    Test       = "DNS SRV-AD01"
    Resultat   = $DnsTest.IPAddress
    Diagnostic = if ($DnsTest.IPAddress -contains "192.168.56.10") {
        "OK"
    }
    else {
        "ALERTE"
    }
}

Write-Host ""
Write-Host "=== RESOLUTION DNS ==="
Write-Host ""

$DnsReport | Format-Table -AutoSize


# ------------------------------------------
# PORT DNS
# ------------------------------------------

$DnsPort = Test-NetConnection `
    "192.168.56.10" `
    -Port 53 `
    -InformationLevel Quiet

$DnsPortReport = [PSCustomObject]@{
    Test       = "DNS TCP/53"
    Resultat   = $DnsPort
    Diagnostic = if ($DnsPort) {
        "OK"
    }
    else {
        "ALERTE"
    }
}

Write-Host ""
Write-Host "=== CONNECTIVITE DNS ==="
Write-Host ""

$DnsPortReport | Format-Table -AutoSize


# ------------------------------------------
# ACTIVE DIRECTORY
# ------------------------------------------

$Domain = Get-ADDomain

$DC = Get-ADDomainController -Discover

$ActiveUsers = Get-ADUser -Filter "Enabled -eq 'True'" |
    Select-Object Name,SamAccountName,Enabled

$ADReport = [PSCustomObject]@{
    Domaine            = $Domain.DNSRoot
    NetBIOS            = $Domain.NetBIOSName
    Controleur         = $DC.HostName[0] -replace '[{}]', ''
    IPv4               = $DC.IPv4Address
    Site               = $DC.Site
    UtilisateursActifs = $ActiveUsers.Count
}

Write-Host ""
Write-Host "=== ACTIVE DIRECTORY ==="
Write-Host ""

$ADReport | Format-Table -AutoSize

Write-Host "Utilisateurs actifs :"
Write-Host ""

$ActiveUsers | Format-Table -AutoSize


# ------------------------------------------
# PARTAGES SMB
# ------------------------------------------

$Shares = Get-SmbShare |
    Where-Object Name -in "Commun","IT","RH"

$ShareReport = $Shares |
    Select-Object Name,Path

Write-Host ""
Write-Host "=== PARTAGES SMB ==="
Write-Host ""

$ShareReport | Format-Table -AutoSize


# ------------------------------------------
# PERMISSIONS SMB
# ------------------------------------------

$SmbPermissionReport = Get-SmbShareAccess -Name "Commun","IT","RH" |
    Select-Object Name,AccountName,AccessRight,AccessControlType

Write-Host ""
Write-Host "=== PERMISSIONS SMB ==="
Write-Host ""

$SmbPermissionReport | Format-Table -AutoSize


# ------------------------------------------
# DIAGNOSTIC NTFS
# ------------------------------------------

$ExpectedNtfsPermissions = @(
    @{
        Path  = "C:\Shares\Commun"
        Group = "NETWORKXYZ\GG-Share-Commun"
    }
    @{
        Path  = "C:\Shares\IT"
        Group = "NETWORKXYZ\GG-Share-IT"
    }
    @{
        Path  = "C:\Shares\RH"
        Group = "NETWORKXYZ\GG-Share-RH"
    }
)

$NtfsDiagnostic = $ExpectedNtfsPermissions |
ForEach-Object {

    $Path = $_.Path
    $ExpectedGroup = $_.Group

    $Acl = Get-Acl $Path

    $Permission = $Acl.Access |
        Where-Object {
            $_.IdentityReference -eq $ExpectedGroup -and
            $_.FileSystemRights -match "Modify" -and
            $_.AccessControlType -eq "Allow"
        }

    [PSCustomObject]@{
        Dossier    = $Path
        Groupe     = $ExpectedGroup
        Droit      = if ($Permission) { "Modify" } else { "Non conforme" }
        Diagnostic = if ($Permission) { "OK" } else { "ALERTE" }
    }
}

Write-Host ""
Write-Host "=== DIAGNOSTIC NTFS ==="
Write-Host ""

$NtfsDiagnostic | Format-Table -AutoSize


# ------------------------------------------
# ESPACE DISQUE
# ------------------------------------------

$DiskReport = Get-Volume |
    Where-Object {
        $_.DriveLetter -and
        $_.DriveLetter -eq "C"
    } |
    Select-Object DriveLetter,FileSystemLabel,
        @{Name="TailleGB";Expression={[math]::Round($_.Size / 1GB, 2)}},
        @{Name="LibreGB";Expression={[math]::Round($_.SizeRemaining / 1GB, 2)}}

Write-Host ""
Write-Host "=== ESPACE DISQUE ==="
Write-Host ""

$DiskReport | Format-Table -AutoSize
