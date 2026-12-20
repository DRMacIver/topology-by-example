---
name: 'A cofinite layer extension is σ-compact if and only if the original space is'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: sigma-compact
status: lean
lean: TopologyByExample.CofiniteLayer.sigmaCompactSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
[σ-compact](../properties/sigma-compact.md) if and only if $X$ is σ-compact.

## Proof

*From $X$ to $L(X)$.* To a countable compact cover of $X$ add the
[compact added layer](cofinite-layer-compact-trace.md).

*From $L(X)$ to $X$.* Intersect a countable compact cover of $L(X)$
with the closed subspace $X$. Each intersection is compact. $\blacksquare$
