---
name: Compact open bases and cofinite-point extensions
kind: transfer
operator: cofinite-point
rule: iff-all
property: compact-open-basis
status: lean
lean: TopologyByExample.CofinitePoint.prespectralSpace_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ has
[a basis of compact open sets](../properties/compact-open-basis.md) if
and only if $X$ does.

## Proof

A compact open basis in the extension gives one in $X$ by taking
those members contained in the open subspace $X$. Conversely, every
compact open set of $X$ remains compact and open in $E(X)$. Add all
open neighbourhoods of the new point, which are
[compact](cofinite-point-compact.md), to complete the basis. $\blacksquare$
