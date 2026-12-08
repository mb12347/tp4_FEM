# TP4 Chorin-Temam

Mailys Ballester, Yann Knepfler

Pour lancer le calcul (par défaut Re=100, n=32, dt=0.01) :

    FreeFem++ main.edp

On peut changer les paramètres, par exemple :

    FreeFem++ main.edp -Re 1000 -nmax 6000

Le code écrit les fichiers historique_*.txt (t, énergie, divergence) et profil_*.txt (profils de vitesse au milieu de la cavité) et enregistre les snapshots dans le dossier figures du dossier en cours sous le format .eps.

Pour les courbes on utilise plot.gp, par exemple :

    gnuplot -e "cas='_Re100_n16_dt0.01 _Re100_n32_dt0.01'; nom='figures/maillage_'" plot.gp
