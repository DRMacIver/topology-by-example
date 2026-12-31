---
name: 'Compact fans over uncountable spaces have no countable dispersion set'
kind: general
concerns:
  properties: [countable, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.MediumCluster5MainClosures.not_hasCountableDispersionSet_onePoint_prod_Ioc
---
## Statement

If $X$ is [uncountable](../properties/countable.md), the
[compact fan](compact-fan-quotient.md) over $X$ has no
[countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

For each $x\in X$, the positive part $\{x\}\times(0,1]$ of the
corresponding ray is connected and contains at least two points.
These sets are pairwise disjoint. A countable set therefore misses
at least one of them, so its complement cannot be
[totally disconnected](../properties/totally-disconnected.md).
$\blacksquare$
