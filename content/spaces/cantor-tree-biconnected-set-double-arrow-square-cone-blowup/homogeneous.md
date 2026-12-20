---
value: false
status: lean
lean: TopologyByExample.LiphamConeDoubleArrow.DoubleArrowSquareCone.not_homogeneousSpace
---
## Proof

Every point of $G$ has the metrizable open neighbourhood $G$. We find a point of $\Phi$ with no
metrizable open neighbourhood.

Take $0 < x < 1$ and let $f = ((x, 1), (x, 1))$. No open neighbourhood of $f$ is metrizable:
it contains $J \times \{(x, 1)\}$ for an open interval $J$ of the double arrow about $(x, 1)$. If the
neighbourhood were metrizable, then $J$, an open subset of a separable space, would be separable and metrizable, hence
second countable; but $J$ contains uncountably many pairs of adjacent points $(y, 0) < (y, 1)$, which
forces every base of $J$ to be uncountable.

Consequently the point $z = (p, (f, 1))$ of $\Phi$ has no metrizable open neighbourhood $U$ in $X$, for
$U \cap \Phi$ would correspond to a metrizable open neighbourhood of $f$ in $F$. So no homeomorphism of
$X$ carries a point of $G$ to $z$. $\blacksquare$
