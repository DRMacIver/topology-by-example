---
name: Unions of positive blocks are cozero sets
status: lean
lean: TopologyByExample.FewMapsLimits.cozero_part
order: 3
---
## Statement

For every sequence $g:\mathbb N\to\mathbb N$, the union of the
[blocks](../index.md) $B_{g(n)+1}$ is a cozero set.

## Proof

Each indicated block is clopen. Its characteristic function is
continuous, so the uniformly convergent sum
$$
\sum_{n=0}^{\infty}2^{-n-1}\mathbf{1}_{B_{g(n)+1}}
$$
is continuous and is positive exactly on the given union. $\blacksquare$
