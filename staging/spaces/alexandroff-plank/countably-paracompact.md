---
value: false
status: lean
lean: TopologyByExample.AlexandroffPlank.not_countablyParacompactSpace
---
For $m \in \mathbb{N}$ let $y_m = -1/(m + 2)$, and for each $n$ let
$F_n = \{(\omega_1, y_m) : m \ge n\}$.

*The sets $F_n$ are closed, decrease and have empty intersection.* The points $y_m$, $m \ge n$,
converge to $0$, so $K_n = \{0\} \cup \{y_m : m \ge n\}$ is compact, hence closed in $J$; so
$\{\omega_1\} \times K_n$ is closed in $P$, hence in $X$. The set $U(0, 2)$ is open and contains
$c = (\omega_1, 0)$ but no point $(\omega_1, y_m)$, since $y_m < 0$. So
$F_n = (\{\omega_1\} \times K_n) \setminus U(0, 2)$ is closed. The sets decrease by definition, and
their intersection is empty, since the $y_m$ are distinct: a point $(\omega_1, y_m)$ does not lie
in $F_{m+1}$.

Suppose that $X$ is countably paracompact. By the theorem on
[decreasing closed sets with empty intersection in a countably paracompact space](../../theorems/countably-paracompact-decreasing-closed-sets.md),
there are open sets $G_0 \supseteq G_1 \supseteq \cdots$ with $F_n \subseteq G_n$ for every $n$ and
$\bigcap_n \overline{G_n} = \emptyset$.

Fix $m$. The map $s \mapsto (s, y_m)$ from $[0, \omega_1]$ to $X$ is continuous, since its image
avoids $c$ and it is continuous into $P$, and $(\omega_1, y_m) \in F_m \subseteq G_m$. Since
[$[0, \omega_1]$ carries the order topology](../omega-one-plus-one/results/ordinal-space.md), there
is a countable ordinal $b_m$ with $(s, y_m) \in G_m$ for every countable ordinal $s > b_m$. As
[countable sets of countable ordinals are bounded](../omega-one/results/countable-sets-bounded.md)
and [$\omega_1$ has no greatest element](../omega-one/results/no-greatest-element.md), there is a
countable ordinal $\beta > b_m$ for every $m$. Then $(\beta, y_m) \in G_m$ for every $m$.

The map $y \mapsto (\beta, y)$ from $J$ to $X$ is continuous, for the same reason, so
$(\beta, y_m) \to (\beta, 0)$. For each $n$ the points $(\beta, y_m)$ with $m \ge n$ lie in
$G_m \subseteq G_n$, so $(\beta, 0) \in \overline{G_n}$. Hence
$(\beta, 0) \in \bigcap_n \overline{G_n}$, a contradiction. $\blacksquare$
