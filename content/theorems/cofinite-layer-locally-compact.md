---
name: 'A cofinite layer extension is locally compact if and only if the original space is'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: locally-compact
status: lean
lean: TopologyByExample.CofiniteLayer.locallyCompactSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
[locally compact](../properties/locally-compact.md) if and only if $X$ is locally compact.

## Proof

*From $X$ to $L(X)$.* Suppose $X$ is locally compact. Let $U$ be an
open neighbourhood of $x$ in $L(X)$ and let $D$ be the added layer.
If $x\in X$, choose a compact neighbourhood $K$ of $x$ in $X$ inside
$U\cap X$. Then $K\cup(U\cap D)$ contains the open neighbourhood
$\operatorname{int}_X(K)\cup(U\cap D)$ of $x$ and is
[compact](cofinite-layer-compact-trace.md). If $x\in D$, $U\cap D$
itself is a compact open neighbourhood.

*From $L(X)$ to $X$.* Each open neighbourhood in $X$ is the trace of one
in $L(X)$. Intersecting a compact neighbourhood inside the latter with
the closed subspace $X$ gives a compact neighbourhood in the former. $\blacksquare$
