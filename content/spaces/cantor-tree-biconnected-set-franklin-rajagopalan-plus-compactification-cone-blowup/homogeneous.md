---
value: false
status: lean
lean: TopologyByExample.LiphamConeFranklin.FranklinPlusCone.not_homogeneousSpace
---
## Proof

Every point of $G$ has the metrizable open neighbourhood $G$. We find a point of $\Phi$ with no
metrizable open neighbourhood.

Let $f$ be the point at infinity of the compactified rational sequence topology. It
[has no countable neighbourhood base](../rational-sequence-compactification/first-countable.md), so no
open neighbourhood of $f$ is metrizable.

Consequently the point $z = (p, (f, 1))$ of $\Phi$ has no metrizable open neighbourhood $U$ in $X$, for
$U \cap \Phi$ would correspond to a metrizable open neighbourhood of $f$ in $F$. So no homeomorphism of
$X$ carries a point of $G$ to $z$. $\blacksquare$
