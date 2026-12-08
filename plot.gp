# gnuplot -e "cas='_Re100_n16_dt0.01 _Re100_n32_dt0.01'; nom='figures/maillage_'" plot.gp

if (!exists("cas")) cas = "_Re100_n32_dt0.01"
if (!exists("nom")) nom = ""

set terminal pngcairo size 900,650 enhanced font "Helvetica,12"
set grid
set key box opaque

titre(s) = s[2:]

# ---------------------------------------------------------------------
# Energie cinétique
# ---------------------------------------------------------------------
set output nom."energie.png"
set title "Energie cinétique E(t) = 1/2 ∫ |u|^2"
set xlabel "t"
set ylabel "E(t)"
set key bottom right
plot for [s in cas] "historique".s.".txt" u 1:2 w l lw 2 t titre(s) noenhanced

# ---------------------------------------------------------------------
# Divergence
# ---------------------------------------------------------------------
set output nom."divergence.png"
set title "Incompressibilité : ||div u||_{L^2}"
set ylabel "||div u||_{L^2}"
set key top right
plot for [s in cas] "historique".s.".txt" u 1:4 w l lw 2 t "u(n+1), ".titre(s) noenhanced, \
     for [s in cas] "historique".s.".txt" u 1:3 w l lw 1 dt 2 t "u*(n+1/2), ".titre(s) noenhanced

# ---------------------------------------------------------------------
# Profil u1(0.5, y)
# ---------------------------------------------------------------------
set output nom."profil_u1.png"
set title "Profil u_1(0.5, y)"
set xlabel "u_1"
set ylabel "y"
set key bottom right
plot for [s in cas] "profil_u1_x05".s.".txt" u 2:1 w l lw 2 t titre(s) noenhanced

# ---------------------------------------------------------------------
# Profil u2(x, 0.5)
# ---------------------------------------------------------------------
set output nom."profil_u2.png"
set title "Profil u_2(x, 0.5)"
set xlabel "x"
set ylabel "u_2"
set key top right
plot for [s in cas] "profil_u2_y05".s.".txt" u 1:2 w l lw 2 t titre(s) noenhanced

unset output
