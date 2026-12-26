---
name: 'Compactness or discreteness for metrizable spaces with dense isolated points'
kind: implication
hypotheses: [metrizable, compact-open-homeo-group, dense-isolated-points, ~discrete]
conclusion: compact
status: lean
lean: TopologyByExample.CompactOpenShifts.compactSpace_of_dense_isolated
---
## Statement

Let $X$ be [metrizable](../properties/metrizable.md) and
[nondiscrete](../properties/discrete.md), with
[dense isolated points](../properties/dense-isolated-points.md).
If its [compact-open homeomorphism group](../properties/compact-open-homeo-group.md)
is a topological group then $X$ is [compact](../properties/compact.md).

## Proof

Apply the [compactness or discreteness theorem](dense-isolated-metrizable-compact-open-homeo-group.md)
to $X$. Nondiscreteness eliminates the second possibility. $\blacksquare$
