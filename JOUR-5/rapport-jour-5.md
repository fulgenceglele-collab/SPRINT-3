# Sprint 03 — Jour 5 : audit et rendu

## Preuve de l’audit

Le script `Get-SonagriAccess.ps1` a exporté les membres de `GS_Qualite` vers `C:\audit\acces-qualite.csv`. L’export contient trois comptes : `c.tchibozo`, `m.adegla` et `s.tossou`. Le compte `s.tossou` a été ajouté manuellement hors du CSV d’import et a été détecté par l’audit.

Les droits NTFS relevés sur `C:\Partages\Qualite` sont `SYSTEM : FullControl`, `BUILTIN\Administrateurs : FullControl` et `SONAGRI\GS_Qualite : Modify`. Le partage SMB `Qualite$` accorde le contrôle total à `Tout le monde`; les droits NTFS déterminent l’accès effectif.

## Réponse à Mme Lawson

1. Les accès au partage Qualite$ sont attribués par le groupe `GS_Qualite`.
2. L’export `acces-qualite.csv` recense trois comptes, dont `s.tossou`, ajouté hors du CSV d’import.
3. Le test confirme que `c.tchibozo` peut écrire, tandis que `m.ahouandjinou`, qui n’appartient pas à `GS_Qualite`, reçoit `NT_STATUS_ACCESS_DENIED`.

## Validation de fin de sprint

La commande de validation a affiché le domaine `sonagri.local`, les OU, les six groupes `GS_*`, la zone DNS, l’étendue DHCP `Cotonou-LAN` et les membres de `GS_Qualite`. Elle a compté Cotonou : 5 utilisateurs, Parakou : 5 utilisateurs et Bohicon : 6 utilisateurs (dont `s.tossou`).

