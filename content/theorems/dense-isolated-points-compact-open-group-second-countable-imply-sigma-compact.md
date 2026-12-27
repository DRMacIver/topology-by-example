---
name: 'A σ-compactness obstruction for spaces with dense isolated points'
kind: implication
hypotheses: [t2, second-countable, dense-isolated-points, ~sigma-compact]
conclusion: ~compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_dense_isolated_not_sigmaCompact
---
## Statement

In a [second-countable](../properties/second-countable.md)
[Hausdorff](../properties/t2.md) space with
[dense isolated points](../properties/dense-isolated-points.md),
failure of [σ-compactness](../properties/sigma-compact.md) prevents the
[compact-open homeomorphism group](../properties/compact-open-homeo-group.md)
from being a topological group.

## Proof

By the [obstruction to continuity of inversion](dense-isolated-not-sigma-compact-not-compact-open-homeo-group.md),
inversion fails to be continuous under these hypotheses. A topological
group has continuous inversion. $\blacksquare$
