---
name: 'Small diagonals on a countable family of open Fσ sets and its remainder'
kind: general
concerns:
  properties: [small-diagonal, gdelta-space]
status: lean
lean: TopologyByExample.HalfLineBridges.Partition.open_sets
---
## Statement

Let $U_0,U_1,\ldots$ be open
[$F_\sigma$](../glossary/g-delta-and-f-sigma-sets.md) subsets of $X$. If
each $U_n$ and $X\setminus\bigcup_n U_n$ have a
[small diagonal](../properties/small-diagonal.md), so does $X$.

## Proof

Replace $U_n$ by $U_n\setminus\bigcup_{i<n}U_i$. The new pieces
are $F_\sigma$ since we intersect an $F_\sigma$ set with a closed
set. They [inherit small diagonals](small-diagonal-injections.md)
from the original sets. Together with the closed remainder they
form a [countable $F_\sigma$ partition](small-diagonal-fsigma-partition.md)
of $X$. $\blacksquare$

In a [$G_\delta$ space](../properties/gdelta-space.md) every open set is automatically $F_\sigma$.
