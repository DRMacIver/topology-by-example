---
name: 'A cofinite layer extension is $T_D$ if and only if the original space is'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: t-d
status: lean
lean: TopologyByExample.CofiniteLayer.tdSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
[$T_D$](../properties/t-d.md) if and only if $X$ is $T_D$.

## Proof

*From $X$ to $L(X)$.* Suppose each singleton of $X$ is the intersection
of an open set and a closed set in $X$. Adjoin the new layer to the
open set. The closed set remains closed because $X$ is closed, and the
intersection is unchanged. Every new singleton is itself closed.

*From $L(X)$ to $X$.* Intersect the open and closed sets defining each
old singleton with $X$. $\blacksquare$
