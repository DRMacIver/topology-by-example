---
value: false
status: lean
lean: TopologyByExample.LiphamConeFranklin.FranklinPlusCone.not_countableDenseHomogeneousSpace
---
## Proof

Let $f$ be the point at infinity of the compactified rational sequence topology. It
[has no countable neighbourhood base](../rational-sequence-compactification/first-countable.md), so no
open neighbourhood of $f$ is metrizable.

Consequently the point $z = (p, (f, 1))$ has no metrizable open neighbourhood in $X$, since $\Phi$ is a
copy of $F$.

Take a countable set $Q \subseteq G$ dense in the separable metrizable space $G$, and hence in $X$. Both
$Q$ and $Q \cup \{z\}$ are countable dense sets. A homeomorphism $h$ of $X$ with
$h(Q \cup \{z\}) = Q$ would send $z$ to a point of $G$, and then $h^{-1}(G)$ would be a metrizable open
neighbourhood of $z$. $\blacksquare$
