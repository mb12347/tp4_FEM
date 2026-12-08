# =====================================================================
# TP4 - Tracés gnuplot des résultats de main.edp
#
# Utilisation :
#   gnuplot plot.gp                                   (cas par défaut)
#   gnuplot -e "cas='_Re100_n32_dt0.01'" plot.gp
#   gnuplot -e "cas='_Re100_n16_dt0.01 _Re100_n32_dt0.01 _Re100_n64_dt0.01'" plot.gp
#   gnuplot -e "cas=...; nom='maillage_'" plot.gp     (préfixe des images)
#
# Plusieurs cas (séparés par des espaces) sont superposés : utile pour la Q4.
# Sorties : energie.png, divergence.png, profil_u1.png, profil_u2.png
# =====================================================================

if (!exists("cas")) cas = "_Re100_n32_dt0.01"
if (!exists("nom")) nom = ""          # préfixe des images produites

set terminal pngcairo size 900,650 enhanced font "Helvetica,12"
set grid
set key box opaque

# Valeurs de référence de Ghia et al. (1982), Re = 100
$ghia_u << EOD
1.0000  1.00000
0.9766  0.84123
0.9688  0.78871
0.9609  0.73722
0.9531  0.68717
0.8516  0.23151
0.7344  0.00332
0.6172 -0.13641
0.5000 -0.20581
0.4531 -0.21090
0.2813 -0.15662
0.1719 -0.10150
0.1016 -0.06434
0.0703 -0.04775
0.0625 -0.04192
0.0547 -0.03717
0.0000  0.00000
EOD

$ghia_v << EOD
1.0000  0.00000
0.9688 -0.05906
0.9609 -0.07391
0.9531 -0.08864
0.9453 -0.10313
0.9063 -0.16914
0.8594 -0.22445
0.8047 -0.24533
0.5000  0.05454
0.2344  0.17527
0.2266  0.17507
0.1563  0.16077
0.0938  0.12317
0.0781  0.10890
0.0703  0.10091
0.0625  0.09233
0.0000  0.00000
EOD

# Ghia affiché seulement si un des cas est à Re = 100
ghia = (strstrt(cas, "_Re100_") > 0)

# Titre de légende : suffixe sans le "_" initial
titre(s) = s[2:]

# ---------------------------------------------------------------------
# Q6 : énergie cinétique E(t)
# ---------------------------------------------------------------------
set output nom."energie.png"
set title "Energie cinétique E(t) = 1/2 ∫ |u|^2"
set xlabel "t"
set ylabel "E(t)"
set key bottom right
plot for [s in cas] "historique".s.".txt" u 1:2 w l lw 2 t titre(s) noenhanced

# ---------------------------------------------------------------------
# Q5 : divergence ||div u||_{L2}
# ---------------------------------------------------------------------
set output nom."divergence.png"
set title "Incompressibilité : ||div u||_{L^2}"
set ylabel "||div u||_{L^2}"
set key top right
plot for [s in cas] "historique".s.".txt" u 1:4 w l lw 2 t "u(n+1), ".titre(s) noenhanced, \
     for [s in cas] "historique".s.".txt" u 1:3 w l lw 1 dt 2 t "u*(n+1/2), ".titre(s) noenhanced

# ---------------------------------------------------------------------
# Profil u1(0.5, y) sur l'axe vertical médian
# ---------------------------------------------------------------------
set output nom."profil_u1.png"
set title "Profil u_1(0.5, y)"
set xlabel "u_1"
set ylabel "y"
set key bottom right
if (ghia) {
    plot for [s in cas] "profil_u1_x05".s.".txt" u 2:1 w l lw 2 t titre(s) noenhanced, \
         $ghia_u u 2:1 w p pt 7 ps 1.2 lc rgb "black" t "Ghia et al. (Re=100)"
} else {
    plot for [s in cas] "profil_u1_x05".s.".txt" u 2:1 w l lw 2 t titre(s) noenhanced
}

# ---------------------------------------------------------------------
# Profil u2(x, 0.5) sur l'axe horizontal médian
# ---------------------------------------------------------------------
set output nom."profil_u2.png"
set title "Profil u_2(x, 0.5)"
set xlabel "x"
set ylabel "u_2"
set key top right
if (ghia) {
    plot for [s in cas] "profil_u2_y05".s.".txt" u 1:2 w l lw 2 t titre(s) noenhanced, \
         $ghia_v u 1:2 w p pt 7 ps 1.2 lc rgb "black" t "Ghia et al. (Re=100)"
} else {
    plot for [s in cas] "profil_u2_y05".s.".txt" u 1:2 w l lw 2 t titre(s) noenhanced
}

unset output
