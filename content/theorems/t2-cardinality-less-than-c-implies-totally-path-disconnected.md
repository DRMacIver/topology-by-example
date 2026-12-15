---
name: Hausdorff spaces of cardinality less than the continuum are totally path disconnected
kind: implication
hypotheses: [t2, cardinality-less-than-c]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.totallyPathDisconnectedSpace_of_mk_lt_continuum
---
## Statement

Every [Hausdorff](../properties/t2.md) space of [cardinality less than the continuum](../properties/cardinality-less-than-c.md) is [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

A nonconstant path in a Hausdorff space contains an arc, a subspace homeomorphic to $[0, 1]$, which has $\mathfrak{c}$ points. So in a Hausdorff space with fewer than $\mathfrak{c}$ points every path is constant. $\blacksquare$
