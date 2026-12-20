---
name: 'A cofinite layer extension is T₀ if and only if the original space is'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: t0
status: lean
lean: TopologyByExample.CofiniteLayer.t0Space_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
[T₀](../properties/t0.md) if and only if $X$ is T₀.

## Proof

*From $X$ to $L(X)$.* If $X$ is T₀, two distinct points of $X$ are
distinguished by an open set of $X$. Adjoining the entire new layer
makes it open in $L(X)$. For a pair including a new point, the complement
of that point is open and contains the other point.

*From $L(X)$ to $X$.* Open sets distinguishing two points of $X$ in
the extension restrict to open sets distinguishing them in $X$. $\blacksquare$
