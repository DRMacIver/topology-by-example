---
name: Compactness after adding a countable cofinite layer
kind: transfer
operator: countable-cofinite-layer
rule: iff-all
property: compact
status: lean
lean: TopologyByExample.CofiniteLayer.compactSpace_iff
---
## Statement

The [countable cofinite layer extension](../operators/countable-cofinite-layer.md)
of $X$ is [compact](../properties/compact.md) if and only if $X$ is.

## Proof

The added layer is compact, since a single nonempty open set
leaves only finitely many of its points uncovered. If $X$ is
compact then so is its union with the layer. Conversely, $X$ is
closed in the extension. $\blacksquare$
