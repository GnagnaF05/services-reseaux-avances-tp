# Services Réseaux Avancés — Travaux pratiques

**École Supérieure Polytechnique — UCAD**
Département Génie Informatique | L3 GLSI | Semestre 5 — 2026
**Enseignant :** Dr GUEYE
**Étudiants :** Mouhamadou Lo et Gnagna Fally Signaté

## Contenu du dépôt

| Dossier / fichier | Description |
|---|---|
| `rapports/Rapport_TP_VNC_noVNC_binome.pdf` | Rapport du TP VNC et noVNC (TigerVNC, XFCE, tunnel SSH, noVNC) |
| `rapports/Rapport_TP_SSH.docx` | Rapport du TP SSH |
| `rapports/Rapport_TP_RDP.docx` | Rapport du TP RDP |
| `vnc-novnc/scripts/` | Script d'installation, fichier `xstartup`, commandes utiles |

## TP VNC et noVNC — résumé

- **Serveur :** Ubuntu 24.04 LTS (VirtualBox, accès par pont), TigerVNC + XFCE
- **Client :** Windows avec TigerVNC Viewer
- **Sécurité :** tunnel SSH (`ssh -L 5901:localhost:5901 ...`), chiffrement vérifié avec `ss` et `auth.log`
- **Accès navigateur :** noVNC + websockify (port 6080)
- **Problème rencontré :** avec `startxfce4 &` dans `xstartup`, la session se ferme aussitôt (« exited too early »). Correction : retirer le `&`.
- **Après redémarrage :** VNC et noVNC ne redémarrent pas seuls (il faudrait des services systemd).

Voir `vnc-novnc/scripts/commandes.md` pour les commandes.
