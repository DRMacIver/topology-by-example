---
name: A cofinite-point extension is T₁ iff the space is
kind: transfer
operator: cofinite-point
rule: iff-all
property: t1
status: lean
lean: TopologyByExample.CofinitePoint.t1Space_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is
[T₁](../properties/t1.md) if and only if $X$ is T₁.

## Proof

Necessity follows by restriction to $X$. Conversely, the complement
of any singleton is cofinite and has open trace on $X$ when $X$ is T₁. $\blacksquare$
