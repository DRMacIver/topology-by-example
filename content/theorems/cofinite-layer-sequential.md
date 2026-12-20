---
name: 'A cofinite layer extension is sequential if and only if the original space is'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: sequential
status: lean
lean: TopologyByExample.CofiniteLayer.sequentialSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
[sequential](../properties/sequential.md) if and only if $X$ is sequential.

## Proof

*From $X$ to $L(X)$.* Suppose $X$ is sequential and $S$ is sequentially
closed in $L(X)$. Then $S\cap X$ is sequentially closed and hence closed
in $X$, so also closed in $L(X)$. If $S\setminus X$ is finite, it is a
finite union of closed singletons, so $S$ is closed. Otherwise a sequence
of distinct points of $S\setminus X$
[converges to every point](cofinite-layer-unique-sequential-limits.md),
so $S=L(X)$.

*From $L(X)$ to $X$.* A sequentially closed subset of $X$ is sequentially
closed in $L(X)$ since every limit of a sequence in the closed copy of
$X$ lies there and is a limit in $X$. Hence sequentiality of $L(X)$
makes that subset closed in $L(X)$ and in $X$. $\blacksquare$
