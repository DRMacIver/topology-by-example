---
value: false
status: lean
lean: TopologyByExample.LiphamConeSums.FranklinSorgenfreyCone.not_countableDenseHomogeneousSpace
---
## Proof

Let $f$ be a point of the Sorgenfrey line summand. No open neighbourhood of $f$ is metrizable:
it contains an interval $[a, b)$, which is separable but not second countable.

Consequently the point $z = (p, (f, 1))$ has no metrizable open neighbourhood in $X$, since $\Phi$ is a
copy of $F$.

Take a countable set $Q \subseteq G$ dense in the separable metrizable space $G$, and hence in $X$. Both
$Q$ and $Q \cup \{z\}$ are countable dense sets. A homeomorphism $h$ of $X$ with
$h(Q \cup \{z\}) = Q$ would send $z$ to a point of $G$, and then $h^{-1}(G)$ would be a metrizable open
neighbourhood of $z$. $\blacksquare$
