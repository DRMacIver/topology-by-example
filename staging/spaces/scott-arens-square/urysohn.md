---
value: true
status: lean
lean: TopologyByExample.ScottArensSquare.instT25Space
---
We use the notation of the definition of the space. Let $p \ne q$ be points of $X$; we find
neighbourhoods of them with disjoint closures.

The height $p \mapsto p_y$ is continuous, since every $U_\varepsilon(z)$ lies within
$\varepsilon$ of $z_y$. So the closure of a set lying in a closed band
$\{z : |z_y - c| \le r\}$ lies in that band.

*Different heights.* Let $r = |p_y - q_y|/3$. The sets $\{z : |z_y - p_y| < r\}$ and
$\{z : |z_y - q_y| < r\}$ are open neighbourhoods of $p$ and $q$, and their closures lie in the
disjoint bands $|z_y - p_y| \le r$ and $|z_y - q_y| \le r$.

*The same height.* Distinct points of $S \cup M$ have distinct heights, so $p$ and $q$ both lie on
the axis: $\{p, q\} = \{L, R\}$. The sets $\{z : z_x > \tfrac14\}$ and $\{z : z_x < \tfrac34\}$
are open: each contains a basic neighbourhood of each of its points ($U_1(R)$ or $U_1(L)$ for a
corner, the strips for a point of $M$, which lie in $\tfrac14 < x < \tfrac34$, and a small square
for a point of $S$). So $\{z : z_x \le \tfrac14\}$ and $\{z : z_x \ge \tfrac34\}$ are closed,
and they contain $U_1(L)$ and $U_1(R)$ respectively. Hence the closures of $U_1(L)$ and $U_1(R)$
are disjoint. $\blacksquare$
