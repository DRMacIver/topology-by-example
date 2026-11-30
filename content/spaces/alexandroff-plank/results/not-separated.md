---
name: The corner cannot be separated from the bottom edge
status: lean
lean: TopologyByExample.AlexandroffPlank.not_separated
order: 1
---
## Statement

The bottom edge $B = \{(s, 0) : s < \omega_1\}$ is closed in $X$ and does not contain the corner
$c$, and every neighbourhood of $c$ meets every open set containing $B$.

## Proof

*$B$ is closed.* Let $z \notin B$. If $z = c$, the open set $U(0, 2)$ contains $c$ and misses $B$,
since its other points have positive second coordinate. Otherwise $z$ does not lie in
$[0, \omega_1] \times \{0\} = B \cup \{c\}$, which is closed in $P$; its complement is an open set
of $P$, hence of $X$, containing $z$ and missing $B$.

The corner is not in $B$, whose points have countable first coordinate.

*Every neighbourhood $N$ of $c$ meets every open set $V \supseteq B$.* The set $N$ contains some
$U(\alpha, n)$. Choose a countable ordinal $s > \alpha$. The point $(s, 0)$ lies in $B \subseteq V$,
and the map $y \mapsto (s, y)$ from $J$ to $X$ is continuous, since its image avoids $c$ and it is
continuous into $P$. So some interval around $0$ in $J$ is mapped into $V$, and it contains a
number $y$ with $0 < y < 1/n$. Then $(s, y) \in V \cap U(\alpha, n) \subseteq V \cap N$.
$\blacksquare$
