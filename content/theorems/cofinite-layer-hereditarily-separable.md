---
name: 'A cofinite layer extension is hereditarily separable if and only if the original space is'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: hereditarily-separable
status: lean
lean: TopologyByExample.CofiniteLayer.hereditarilySeparableSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
[hereditarily separable](../properties/hereditarily-separable.md) if and only if $X$ is hereditarily separable.

## Proof

*From $X$ to $L(X)$.* Suppose $X$ is hereditarily separable and
$S\subseteq L(X)$. If $S\setminus X$ is infinite, a countably infinite
subset of it meets every nonempty relatively open subset of $S$.
Otherwise adjoin the finitely many points of $S\setminus X$ to a
countable dense subset of $S\cap X$ to obtain one in $S$.

*From $L(X)$ to $X$.* Every subspace of $X$ is a subspace of $L(X)$. $\blacksquare$
