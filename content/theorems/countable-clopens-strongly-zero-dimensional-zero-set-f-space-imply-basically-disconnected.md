---
name: Basic disconnectedness from clopen separation of cozero sets
kind: implication
hypotheses: [countably-many-clopen-sets, strongly-zero-dimensional, zero-set-f-space]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.CountablyManyClopenSets.basicallyDisconnected
---
## Statement

Every [strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
[F-space in the zero-set sense](../properties/zero-set-f-space.md) with
[countably many clopen sets](../properties/countably-many-clopen-sets.md)
is [basically disconnected](../properties/basically-disconnected.md).

## Proof

The real line is [perfectly normal](metrizable-implies-perfectly-normal.md)
and Hausdorff, so every continuous $f\colon X\to\mathbb R$ has
[finite range](countable-clopens-zero-set-f-space-finite-images.md).
Its cozero set is the union of the finitely many closed fibres over
nonzero values. Thus every cozero set is closed as well as open and
has open closure. $\blacksquare$
