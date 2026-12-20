---
name: Scatteredness of the Kolmogorov quotient
kind: general
concerns:
  properties: [scattered]
status: lean
lean: TopologyByExample.scatteredBy_inseparable_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $X$ is [scattered](../properties/scattered.md) if and only if
each nonempty closed subset of $X$ has a nonempty relatively open
part whose points all have the same open neighbourhoods.

## Proof

Write $q$ for the quotient map.

*Necessity.* If the quotient is scattered, take
a nonempty closed subset $A$ of $X$, isolate a point of $q(A)$
in $q(A)$ by an open set and pull this open set back along $q$.
Its intersection with $A$ is contained in a single fibre.

*Sufficiency.* The condition on closed sets holds also for arbitrary
nonempty subsets. Apply it to the closure of the subset, then
intersect the resulting part with the subset, which is dense in its
closure. Given a nonempty subset $S$ of the quotient, take such a
part $W\cap q^{-1}(S)$ with $W$ open in $X$. Its image
$q(W)\cap S$ is a singleton. Since $q^{-1}(q(W))=W$, the set
$q(W)$ is open, isolating this point in $S$. $\blacksquare$
