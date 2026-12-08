
set terminal pngcairo size 900,650 enhanced font "Helvetica,12"
set grid
set key box opaque

set output "figures/execution_time.png"
set title "Temps de calcul pour n = 8, 16, ... 64"
set xlabel "n"
set ylabel "temps de calcul (s)"
set key top left
plot "exec_time.txt" u 1:2 w lp lw 2 t "Chorin-Temam" noenhanced, "exec_time.txt" u 1:3 w lp lw 2 t "Semi-implicite couplée" noenhanced