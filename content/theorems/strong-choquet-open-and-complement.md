---
name: 'The strong Choquet game on an open set and its complement'
kind: general
concerns:
  properties: [strongly-choquet]
status: lean
lean: TopologyByExample.BranchHedgehog.Choquet.open_part
---
## Statement

Suppose $U$ is open in $X$ and both $U$ and $X\setminus U$
are [strongly Choquet](../properties/strongly-choquet.md)
as subspaces. Then $X$ is strongly Choquet.

## Proof

Every nonempty closed set $A$ either has a nonempty relatively
open part $A\cap U$ in $U$ or lies entirely in $X\setminus U$.
The [gluing theorem](strong-choquet-gluing.md) applies.
$\blacksquare$
