# Matrice des droits SMB Sonagri

Test réalisé le **17/12/2026** depuis le client Ubuntu `srv-ubuntu-cotonou`.

| Partage | Chemin | Groupe NTFS | Droit NTFS | Droit SMB | Testé le / résultat |
|---|---|---|---|---|---|
| Public$ | `C:\Partages\Public` | Utilisateurs du domaine | Lecture | Contrôle total | Configuré, accès non testé |
| Compta$ | `C:\Partages\Compta` | GS_Comptabilite | Modifier | Contrôle total | Configuré, accès non testé |
| Qualite$ | `C:\Partages\Qualite` | GS_Qualite | Modifier | Contrôle total | 17/12/2026 : écriture accordée à `c.tchibozo` ; écriture refusée à `m.ahouandjinou` (`NT_STATUS_ACCESS_DENIED`) |
| Direction$ | `C:\Partages\Direction` | GS_Direction | Modifier | Contrôle total | Configuré, accès non testé |
| Scripts$ | `C:\Partages\Scripts` | GS_Informatique : Modifier ; autres utilisateurs du domaine : Lecture | Selon le groupe | Contrôle total | Configuré, accès non testé |

L’héritage NTFS a été rompu sur **Qualite** et **Direction**. La permission SMB est large ; les droits d’accès sont contrôlés par NTFS.

Sur Ubuntu, le partage `Qualite$` est monté dans `/mnt/qualite` (équivalent de lecteur réseau pour ce client Linux).
