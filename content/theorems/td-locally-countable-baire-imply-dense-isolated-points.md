---
name: 'Locally countable Baire $T_D$ spaces have dense isolated points'
kind: implication
hypotheses: [t-d, locally-countable, baire]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.DenseIsolatedPoints.of_baire_locallyCountable
---
## Statement

A [locally countable](../properties/locally-countable.md)
[Baire](../properties/baire.md) [$T_D$](../properties/t-d.md) space has
[dense isolated points](../properties/dense-isolated-points.md).

## Proof

A nonisolated singleton is nowhere dense. Indeed, if the interior of its
closure were nonempty it would contain the point, and by local closedness
the singleton would be open. If some nonempty open set had no isolated
points, it would contain a nonempty countable open set by local
countability. This would be a nonempty open meagre set, contradicting
the Baire property. $\blacksquare$
