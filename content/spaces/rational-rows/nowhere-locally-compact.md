---
value: true
status: lean
lean: TopologyByExample.RationalRows.nowhereLocallyCompactSpace
---
Suppose that a compact set $K$ contains a nonempty open set $U$. Then $U$ contains rational points, since every
neighbourhood of $\infty$ does. Choose a nonzero rational $q\in U$. The set
$T=\{0\}\cup\{\ell_n:n\in\mathbb N\}$ is closed in $\mathbb R$, since $\ell_n\to0$, and does not contain $q$. So there
are rationals $a<q<b$ with $I=[a,b]\cap\mathbb Q\subseteq U$ and $[a,b]\cap T=\varnothing$.

The set $I$ is closed in $\mathbb Q$. It contains only finitely many points of each row, as $\ell_n\notin[a,b]$. So
$I$ is closed in $X$ and is contained in the compact set $K$. Hence $I$ is compact. This is false, since $[a,b]$
contains irrational numbers that are limits of points of $I$. $\blacksquare$
