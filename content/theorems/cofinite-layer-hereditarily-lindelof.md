---
name: 'A cofinite layer extension is hereditarily Lindelöf if and only if the original space is'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: hereditarily-lindelof
status: lean
lean: TopologyByExample.CofiniteLayer.hereditarilyLindelofSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) if and only if $X$ is hereditarily Lindelöf.

## Proof

*From $X$ to $L(X)$.* Suppose $X$ is hereditarily Lindelöf. For any
$S\subseteq L(X)$ the part $S\cap X$ is Lindelöf and $S\setminus X$
is [compact](cofinite-layer-compact-trace.md). An open cover of $S$ has
a countable subfamily covering the first part and a finite subfamily
covering the second.

*From $L(X)$ to $X$.* Every subspace of $X$ is a subspace of $L(X)$. $\blacksquare$
