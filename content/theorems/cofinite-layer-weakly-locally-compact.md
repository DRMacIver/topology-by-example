---
name: 'A cofinite layer extension is weakly locally compact if and only if the original space is'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: weakly-locally-compact
status: lean
lean: TopologyByExample.CofiniteLayer.weaklyLocallyCompactSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
[weakly locally compact](../properties/weakly-locally-compact.md) if and only if $X$ is weakly locally compact.

## Proof

*From $X$ to $L(X)$.* Let $D$ be the added layer. It is a compact open
neighbourhood of each of its points. If $K$ is a compact neighbourhood
of $x$ in $X$, then $K\cup D$ is
[compact](cofinite-layer-compact-trace.md) and contains the open
neighbourhood $\operatorname{int}_X(K)\cup D$ of $x$.

*From $L(X)$ to $X$.* At any $x\in X$, a compact neighbourhood in
$L(X)$ meets the closed subspace $X$ in a compact neighbourhood of $x$. $\blacksquare$
