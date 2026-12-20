---
name: 'A cofinite layer extension is core-compact if and only if the original space is'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: core-compact
status: lean
lean: TopologyByExample.CofiniteLayer.coreCompactSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
[core-compact](../properties/core-compact.md) if and only if $X$ is core-compact.

## Proof

Write $D$ for the added layer and use the
[open cover definition of $V\ll U$](../properties/core-compact.md).

*From $X$ to $L(X)$.* Suppose $X$ is core-compact. Given $x$ in an open
set $U$ of $L(X)$, take an open $W\ll U\cap X$ in $X$ containing $x$ if
$x\in X$, and take $W=\emptyset$ if $x\in D$. Then
$V=W\cup(U\cap D)$ is open and contains $x$. For any open cover of $U$,
restricting to $X$ shows that finitely many members cover $W$. Finitely
many more cover $U\cap D$, which is
[compact](cofinite-layer-compact-trace.md). Hence $V\ll U$.

*From $L(X)$ to $X$.* Suppose $L(X)$ is core-compact. For $x\in U$
with $U$ open in $X$, take an open $V\ll U\cup D$ containing $x$ in
$L(X)$. Any open cover of $U$ in $X$ becomes an open cover of $U\cup D$
upon adjoining $D$ to every member, since $U$ is nonempty. A finite
subfamily covering $V$ gives one covering $V\cap X$ in the original
cover. Thus $V\cap X\ll U$ in $X$. $\blacksquare$
