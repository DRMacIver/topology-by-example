---
name: 'A cofinite layer extension is T₁ if and only if the original space is'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: t1
status: lean
lean: TopologyByExample.CofiniteLayer.t1Space_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
[T₁](../properties/t1.md) if and only if $X$ is T₁.

## Proof

*From $X$ to $L(X)$.* If $X$ is T₁, each of its singletons is closed
in $X$ and hence in $L(X)$ since $X$ is closed there. Each new singleton
has open complement.

*From $L(X)$ to $X$.* A singleton closed in $L(X)$ and contained in $X$
is closed in $X$. $\blacksquare$
