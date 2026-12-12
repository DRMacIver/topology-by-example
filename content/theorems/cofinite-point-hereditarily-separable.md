---
name: Hereditary separability of a cofinite-point extension
kind: transfer
operator: cofinite-point
rule: iff-all
property: hereditarily-separable
status: lean
lean: TopologyByExample.CofinitePoint.hereditarilySeparable_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is [hereditarily separable](../properties/hereditarily-separable.md) if and only if $X$ is.

## Proof

Given any subspace of the extension, take a countable dense set in its trace on $X$ and include the new point if present. Conversely, every subspace of $X$ is a subspace of the extension. $\blacksquare$
