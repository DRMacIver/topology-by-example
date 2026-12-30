---
name: 'Compact neighbourhoods in generalized ordered spaces give local orders'
kind: implication
hypotheses: [go-space, weakly-locally-compact]
conclusion: locally-orderable
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.locallyOrderable_of_weaklyLocallyCompact
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[generalized ordered space](../properties/go-space.md) is
[locally orderable](../properties/locally-orderable.md).

## Proof

Take a compact neighbourhood of the given point. Convex sets in the
ambient order cut out convex sets in the restricted order, so the
neighbourhood is a generalized ordered space. By compactness it is
[linearly orderable](go-space-compact-implies-linearly-orderable.md).
Indeed, the identity to the order topology is a continuous bijection
from a compact space to a Hausdorff one. $\blacksquare$
