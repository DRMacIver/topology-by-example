---
value: false
status: lean
lean: TopologyByExample.LiphamConeCorkscrew.CorkscrewNatPowerCone.not_homogeneousSpace
---
## Proof

Every point of $G$ has the metrizable open neighbourhood $G$. We find a point of $\Phi$ with no
metrizable open neighbourhood.

Let $f$ be the remaining ideal end of the corkscrew. No open neighbourhood $W$ of $f$ is
completely regular, hence none is metrizable. Suppose that $W$ were. The corkscrew is regular and
the full corkscrew is Hausdorff, so $f$ has an open neighbourhood $N$ whose closure lies in $W$ and which misses some
neighbourhood, in the full corkscrew, of the deleted end. Complete regularity of $W$ gives a continuous
function on $W$ that vanishes at $f$ and equals $1$ outside $N$; give it the value $1$ everywhere else,
including at the deleted end. The result is a continuous function on the full corkscrew separating its
two ends, but every such function
[takes the same value at both](../deleted-rational-bernstein-niemytzki-corkscrew/completely-regular.md).

Consequently the point $z = (p, (f, 1))$ of $\Phi$ has no metrizable open neighbourhood $U$ in $X$, for
$U \cap \Phi$ would correspond to a metrizable open neighbourhood of $f$ in $F$. So no homeomorphism of
$X$ carries a point of $G$ to $z$. $\blacksquare$
