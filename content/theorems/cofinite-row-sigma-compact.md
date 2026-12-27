---
name: 'σ-compactness of a cofinite row extension'
kind: transfer
operator: cofinite-row
rule: iff-all
property: sigma-compact
status: lean
lean: TopologyByExample.CofiniteRow.sigmaCompact_iff
---
## Statement

The [cofinite row extension](../operators/cofinite-row.md) of $X$ is
[σ-compact](../properties/sigma-compact.md) if and only if $X$ is.

## Proof

A countable compact cover of $X$ extends to one of the larger space
by adding the singletons of the row. Conversely, intersect a countable
compact cover of the extension with its closed subspace $X$.
Each intersection is compact. $\blacksquare$
