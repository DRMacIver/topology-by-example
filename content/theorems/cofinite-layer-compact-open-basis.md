---
name: 'Compact open bases of cofinite layer extensions'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: compact-open-basis
status: lean
lean: TopologyByExample.CofiniteLayer.prespectralSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ has
a [basis of compact open sets](../properties/compact-open-basis.md) if
and only if $X$ has one.

## Proof

*From $X$ to $L(X)$.* Suppose $X$ has a compact open basis. Let $U$
be open in $L(X)$ and $D$ the added layer. For $x\in U\cap X$, choose
a compact open set $V$ of $X$ with $x\in V\subseteq U\cap X$.
Then $V\cup(U\cap D)$ is open in $L(X)$ and
[compact by its trace](cofinite-layer-compact-trace.md). For $x\in U\cap D$
use $U\cap D$ itself.

*From $L(X)$ to $X$.* Restrict a compact open basis to $X$. Its members
remain compact since $X$ is closed. $\blacksquare$
