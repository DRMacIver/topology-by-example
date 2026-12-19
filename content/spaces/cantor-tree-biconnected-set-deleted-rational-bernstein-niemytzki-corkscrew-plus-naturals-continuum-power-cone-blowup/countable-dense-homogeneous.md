---
value: false
status: lean
lean: TopologyByExample.LiphamConeCorkscrew.CorkscrewNatPowerCone.not_countableDenseHomogeneousSpace
---
## Proof

Let $f$ be the remaining ideal end of the corkscrew. No open neighbourhood $W$ of $f$ is
completely regular, hence none is metrizable. Suppose that $W$ were. The corkscrew is regular and
the full corkscrew is Hausdorff, so $f$ has an open neighbourhood $N$ whose closure lies in $W$ and which misses some
neighbourhood, in the full corkscrew, of the deleted end. Complete regularity of $W$ gives a continuous
function on $W$ that vanishes at $f$ and equals $1$ outside $N$; give it the value $1$ everywhere else,
including at the deleted end. The result is a continuous function on the full corkscrew separating its
two ends, but every such function
[takes the same value at both](../deleted-rational-bernstein-niemytzki-corkscrew/completely-regular.md).

Consequently the point $z = (p, (f, 1))$ has no metrizable open neighbourhood in $X$, since $\Phi$ is a
copy of $F$.

Take a countable set $Q \subseteq G$ dense in the separable metrizable space $G$, and hence in $X$. Both
$Q$ and $Q \cup \{z\}$ are countable dense sets. A homeomorphism $h$ of $X$ with
$h(Q \cup \{z\}) = Q$ would send $z$ to a point of $G$, and then $h^{-1}(G)$ would be a metrizable open
neighbourhood of $z$. $\blacksquare$
