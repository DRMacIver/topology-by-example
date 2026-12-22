---
name: 'Scattered metrizable spaces with a compact-open topological homeomorphism group'
kind: implication
hypotheses: [scattered, metrizable, compact-open-homeo-group, ~discrete]
conclusion: compact
status: lean
lean: TopologyByExample.CompactOpenShifts.compactSpace_of_scattered
---
## Statement

A [scattered](../properties/scattered.md) [metrizable](../properties/metrizable.md) space with a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md) is [compact](../properties/compact.md) or [discrete](../properties/discrete.md).

## Proof

Every nonempty open subset of a scattered space has a point that is isolated in it, and this point is isolated in
the whole space. So the isolated points are dense, and the
[theorem on metrizable spaces with a dense set of isolated points](dense-isolated-metrizable-compact-open-homeo-group.md) applies. $\blacksquare$
