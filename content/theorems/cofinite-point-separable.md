---
name: Separability of a cofinite-point extension
kind: transfer
operator: cofinite-point
rule: iff-all
property: separable
status: lean
lean: TopologyByExample.CofinitePoint.separable_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ has a [countable dense subset](../properties/separable.md) if and only if $X$ does.

## Proof

Adjoin the new point to a countable dense subset of $X$. Conversely, each nonempty open set of $X$ is open in the extension, so a dense set in the extension has dense trace on $X$. $\blacksquare$
