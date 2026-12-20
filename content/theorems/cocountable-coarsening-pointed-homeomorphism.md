---
name: Recovering the pointed space from a cocountable coarsening
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [compact, metrizable, countable, first-countable]
status: lean
lean: TopologyByExample.CocountableAt.homeomorphic_iff
---
## Statement

Let $X$ and $Y$ be uncountable [compact](../properties/compact.md)
[metrizable](../properties/metrizable.md) spaces with chosen points
$p\in X$ and $q\in Y$. The [cocountable coarsenings](../operators/cocountable-coarsening.md)
$\mathcal{C}_p(X)$ and $\mathcal{C}_q(Y)$ are homeomorphic if and only if
there is a homeomorphism $e:X\to Y$ with $e(p)=q$.

## Proof

*From the pointed spaces.* A homeomorphism carrying $p$ to $q$ preserves
openness, avoidance of the chosen point and countability of complements.
So does its inverse, giving a homeomorphism of the coarsenings.

*From the coarsenings.* A homeomorphism $e$ carries $p$ to $q$ by
[uniqueness of the point without a countable neighbourhood base](cocountable-coarsening-chosen-point.md).
Precomposing with the continuous identity $X\to\mathcal{C}_p(X)$
gives a continuous map $X\to\mathcal{C}_q(Y)$. Since $X$ is metrizable
and hence sequential, [the map into $Y$ is continuous](cocountable-coarsening-maps.md).
Apply the same argument to $e^{-1}$ with $Y$ as domain. $\blacksquare$
