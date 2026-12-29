---
name: A closed copy of the Ψ-space
order: 1
status: lean
lean: TopologyByExample.LuzinFence.closed_rim
---
## Statement

The map $x\mapsto(x,t)$ embeds the [Ψ-space](../../luzin-traces/index.md)
as a closed subspace of the [space with the fences](../index.md).

## Proof

The product $X\times V$ is closed since $\{a\}$ is open. It has its
original topology because adjoining $a$ to any open subset of the
product gives an open set. The singleton $\{t\}$ is closed in $V$,
since its complement is the union of the $P_n$. Thus $X\times\{t\}$
is a closed copy of $X$. $\blacksquare$
