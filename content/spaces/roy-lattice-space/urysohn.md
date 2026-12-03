---
value: true
status: lean
lean: instance
---
*Two ordinary points.* Because the sets $C_1, C_2, \dots$ are pairwise
disjoint, any two distinct ordinary points $(r_1, i_1)$ and $(r_2, i_2)$ have
distinct horizontal coordinates $r_1 \ne r_2$. Choose rational open intervals
$(a_1, b_1) \ni r_1$ and $(a_2, b_2) \ni r_2$ with disjoint closures
$[a_1, b_1]$ and $[a_2, b_2]$ in $\mathbb{Q}$, and form the basic
neighbourhoods $U_1 = B(r_1, i_1; a_1, b_1)$ and $U_2 = B(r_2, i_2; a_2, b_2)$.
Any ordinary point $(s, j)$ with $s \notin [a_k, b_k]$ has a basic
neighbourhood whose horizontal interval misses $(a_k, b_k)$, so every ordinary
point in $\overline{U_k}$ has horizontal coordinate in $[a_k, b_k]$. Moreover,
$\omega \notin \overline{U_k}$ because $U_k$ meets only finitely many lines and
therefore misses a basic tail $T_n$. Hence $\overline{U_1}$ and
$\overline{U_2}$ are disjoint.

*An ordinary point and $\omega$.* Given an ordinary point $(r, i)$, choose an
integer $n \ge 1$ with $2n \ge i$. For any $m \ge 1$, the union $L_m$ of lines
$1, \dots, 2m$ is open: the top line $2m$ is even, so its basic neighbourhoods
stay on line $2m$, and every lower line uses only lines up to $2m$. In
particular, $U = L_n$ is an open neighbourhood of $(r, i)$. Its closure
$\overline{U}$ contains only points on lines $1, \dots, 2n + 1$, because the
open tail $T_{n+1}$ (lines $\ge 2n + 2$ together with $\omega$) is disjoint
from $U$. On the other hand, $V = T_{n+2}$ (lines $\ge 2n + 4$ together with
$\omega$) is an open neighbourhood of $\omega$ disjoint from the open set
$L_{n+1}$ (lines $1, \dots, 2n + 2$), so $\overline{V}$ contains only $\omega$
and points on lines $\ge 2n + 3$. Therefore $\overline{U}$ and $\overline{V}$
are disjoint. $\blacksquare$
