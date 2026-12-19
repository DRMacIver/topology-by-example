---
value: false
status: lean
lean: TopologyByExample.LiphamConeDoubleArrow.DoubleArrowSquareCone.not_countableDenseHomogeneousSpace
---
## Proof

Take $0 < x < 1$ and let $f = ((x, 1), (x, 1))$. No open neighbourhood of $f$ is metrizable:
it contains $J \times \{(x, 1)\}$ for an open interval $J$ of the double arrow about $(x, 1)$. If the
neighbourhood were metrizable, then $J$, an open subset of a separable space, would be separable and metrizable, hence
second countable; but $J$ contains uncountably many pairs of adjacent points $(y, 0) < (y, 1)$, which
forces every base of $J$ to be uncountable.

Consequently the point $z = (p, (f, 1))$ has no metrizable open neighbourhood in $X$, since $\Phi$ is a
copy of $F$.

Take a countable set $Q \subseteq G$ dense in the separable metrizable space $G$, and hence in $X$. Both
$Q$ and $Q \cup \{z\}$ are countable dense sets. A homeomorphism $h$ of $X$ with
$h(Q \cup \{z\}) = Q$ would send $z$ to a point of $G$, and then $h^{-1}(G)$ would be a metrizable open
neighbourhood of $z$. $\blacksquare$
