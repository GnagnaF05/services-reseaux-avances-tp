# Commandes utiles

```bash
vncserver :1                      # démarrer la session (port 5901)
vncserver :1 -localhost no        # accepter les connexions du réseau (connexion directe)
vncserver -list                   # lister les sessions
vncserver -kill :1                # arrêter la session
ss -tlnp | grep 5901              # vérifier l'écoute

# Tunnel SSH (depuis Windows, CMD)
ssh -L 5901:localhost:5901 utilisateur@IP_VM
# puis TigerVNC Viewer -> localhost:5901

# noVNC
cd /opt/noVNC && ./utils/novnc_proxy --vnc localhost:5901
# navigateur -> http://IP_VM:6080/vnc.html

# Tunnel SSH pour noVNC
ssh -L 6080:localhost:6080 utilisateur@IP_VM
# navigateur -> http://localhost:6080/vnc.html
```
