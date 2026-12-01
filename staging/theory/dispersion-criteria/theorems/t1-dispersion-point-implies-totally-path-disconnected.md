---
name: T₁ spaces with a dispersion point are totally path disconnected
kind: implication
hypotheses: [t1, has-dispersion-point]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.totallyPathDisconnectedSpace_of_t1Space_of_hasDispersionPoint
---
## Statement

A [T₁](../properties/t1.md) space with a [dispersion point](../properties/has-dispersion-point.md)
is [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Choose a dispersion point $p$. Its complement is totally disconnected.
The [punctured-space criterion](dispersion-point-totally-path-disconnected.md)
therefore makes every path in the space constant. $\blacksquare$
