---
value: true
status: lean
lean: TopologyByExample.Butterfly.regularSpace
---
We show that every point has a neighbourhood base of closed sets.

*At a point $p \in H$.* A neighbourhood of $p$ contains the points of $X$ in a Euclidean closed disc
$\overline{B}(p, r)$, $r > 0$. That set is a neighbourhood of $p$, and it is closed in $X$, being
closed in the Euclidean topology, which is coarser than the topology of $X$ by the result that
[the topology of $X$ is finer than the Euclidean one](results/finer-than-euclidean.md).

*At a point $(x, 0)$.* Let $\varepsilon > 0$ and let
$$C = \{(a, b) \in X : |a - x| \le \varepsilon/2,\ b \le (\varepsilon/2) |a - x|\}.$$
It is closed in the Euclidean topology, hence in $X$, and it contains the neighbourhood
$B_{\varepsilon/2}(x)$ of $(x, 0)$. We show that $C \subseteq B_\varepsilon(x)$. Let
$(a, b) \in C$. If $a = x$, then $0 \le b \le 0$, so $(a, b) = (x, 0)$. Otherwise
$|a - x| \le \varepsilon/2 < \varepsilon$ and $b \le (\varepsilon/2)|a - x| < \varepsilon |a - x|$, so
$(a, b) \in W_\varepsilon(x)$. So every bow-tie at $(x, 0)$ contains a closed neighbourhood of
$(x, 0)$. $\blacksquare$
