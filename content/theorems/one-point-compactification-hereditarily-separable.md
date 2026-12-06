---
name: One-point compactification preserves and reflects hereditary separability
kind: transfer
operator: one-point-compactification
rule: iff-all
property: hereditarily-separable
status: lean
lean: TopologyByExample.CompactHausdorff.onePoint_hereditarilySeparable_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) $\alpha(X)$ is [hereditarily separable](../properties/hereditarily-separable.md) if and only if $X$ is hereditarily separable.

## Proof

Since $X$ embeds into $\alpha(X)$, hereditary separability reflects to $X$. Conversely, any subset of $\alpha(X)$ differs from its trace in $X$ by at most the point at infinity, so adding at most one point to a countable dense subset of the trace yields a countable dense subset. $\blacksquare$
