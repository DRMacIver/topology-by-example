---
value: true
status: lean
lean: TopologyByExample.DeletedOrdinalSquare.omegaBounded
---
## Proof

Let $A\subseteq\Omega$ be countable. The set of coordinates of points of $A$
that are below $\omega_1$ is countable, so it is bounded by a countable ordinal
$\alpha$. Every point of $A$ has at least one coordinate below $\omega_1$.
Consequently $A$ lies in
$$K_\alpha=([0,\alpha]\times W)\cup(W\times[0,\alpha]).$$
Both rectangles are compact. Their union misses the deleted corner and is
closed in $\Omega$. Thus the closure of $A$ in $\Omega$ is a closed subset of
the compact set $K_\alpha$, and hence is compact. $\blacksquare$
