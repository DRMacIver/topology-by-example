---
name: Metacompact basically disconnected locally Euclidean spaces with boundary are discrete
kind: implication
hypotheses: [metacompact, locally-euclidean-half-space, basically-disconnected]
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_metacompact_of_locallyEuclideanHalf_of_basicallyDisconnected
---
## Statement

Every [metacompact](../properties/metacompact.md), [basically disconnected](../properties/basically-disconnected.md), [locally Euclidean (possibly with boundary)](../properties/locally-euclidean-half-space.md) space is [discrete](../properties/discrete.md).

## Proof

Every basically disconnected space is an
[F-space in the zero-set sense](basically-disconnected-implies-zero-set-f-space.md)
and hence an [F-space](zero-set-f-space-implies-f-space.md). A metacompact F-space
that is locally Euclidean (possibly with boundary) is
[discrete](metacompact-locally-euclidean-half-space-f-space-implies-discrete.md). $\blacksquare$
