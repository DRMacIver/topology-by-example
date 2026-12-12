---
name: A cofinite-point extension is T₀ iff the space is
kind: transfer
operator: cofinite-point
rule: iff-all
property: t0
status: lean
lean: TopologyByExample.CofinitePoint.t0Space_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is
[T₀](../properties/t0.md) if and only if $X$ is T₀.

## Proof

The subspace $X$ inherits the T₀ property from $E(X)$. Conversely,
the open set $X$ distinguishes any original point from the new one,
and every open set distinguishing two original points remains open. $\blacksquare$
