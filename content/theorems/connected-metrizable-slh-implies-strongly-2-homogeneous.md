---
name: Strong two-homogeneity of connected metrizable strongly locally homogeneous spaces
kind: implication
hypotheses: [connected, metrizable, strongly-locally-homogeneous]
conclusion: strongly-2-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_of_metrizable_slh
---
## Statement

Every [connected](../properties/connected.md)
[metrizable](../properties/metrizable.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space is [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

If the space is a [cut-point space](../properties/cut-point-space.md), it is
[homeomorphic to the real line](metrizable-slh-cut-point-space-characterisation.md),
which is [strongly 2-homogeneous](../spaces/real-line/strongly-2-homogeneous.md).
Otherwise the [connected puncture argument](connected-t1-slh-not-cut-point-space-implies-strongly-2-homogeneous.md)
applies. $\blacksquare$
