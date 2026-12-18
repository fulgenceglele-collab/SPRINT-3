param(
    [string]$GroupName = "GS_Qualite",
    [string]$FolderPath = "C:\Partages\Qualite",
    [string]$OutputPath = "C:\audit\acces-qualite.csv"
)

$ErrorActionPreference = "Stop"
Import-Module ActiveDirectory

if (-not (Test-Path -LiteralPath $FolderPath -PathType Container)) {
    throw "Dossier introuvable : $FolderPath"
}

Get-ADGroup -Identity $GroupName -ErrorAction Stop | Out-Null

$Members = @(
    Get-ADGroupMember -Identity $GroupName -Recursive |
    Where-Object { $_.objectClass -eq "user" } |
    ForEach-Object {
        Get-ADUser -Identity $_.DistinguishedName -Properties Department,Office,LastLogonDate,Enabled
    }
)

$OutputDirectory = Split-Path -Parent $OutputPath
if (-not (Test-Path -LiteralPath $OutputDirectory)) {
    New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
}

$Report = $Members |
    Sort-Object Name |
    Select-Object Name,SamAccountName,Department,Office,Enabled,LastLogonDate

$Report | Export-Csv -LiteralPath $OutputPath -NoTypeInformation -Encoding UTF8

Write-Host "Membres trouvés : $($Members.Count)" -ForegroundColor Cyan
$Report | Format-Table -AutoSize
Write-Host "CSV créé : $OutputPath" -ForegroundColor Green

Write-Host "`nDroits NTFS :" -ForegroundColor Cyan
(Get-Acl -LiteralPath $FolderPath).Access |
    Select-Object IdentityReference,FileSystemRights,AccessControlType,IsInherited |
    Format-Table -AutoSize

Write-Host "`nDroits SMB :" -ForegroundColor Cyan
$Share = Get-SmbShare | Where-Object { $_.Path -eq $FolderPath } | Select-Object -First 1
Get-SmbShareAccess -Name $Share.Name |
    Select-Object Name,AccountName,AccessControlType,AccessRight |
    Format-Table -AutoSize