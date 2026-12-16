---
name: Every fence envelope is strongly connected
kind: transfer
operator: fence-envelope
clauses:
  - [result.strongly-connected]
status: lean
lean: TopologyByExample.FenceEnvelope.stronglyConnectedSpace
---
## Statement

The [fence envelope](../operators/fence-envelope.md) $E(X)$ of every
space $X$ is [strongly connected](../properties/strongly-connected.md).

## Proof

Let $f:E(X)\to\mathbb R$ be continuous. It is constant on the indiscrete
column zero. Fix a label $z\in X^*$. Of the two points $(n,z)$ and
$(n+1,z)$, every open neighbourhood of the one in the even column
contains the other. Their images under $f$ must therefore coincide.
It follows by induction that $f$ takes the same value on all numbered
columns.

For each $x\in X$, the sequence $((n,x))_{n\in\mathbb N}$ converges
to $(\infty,x)$ by the open trace condition on $\mathbb N^*\times X$.
Continuity gives the same value throughout the limit column.
$\blacksquare$
