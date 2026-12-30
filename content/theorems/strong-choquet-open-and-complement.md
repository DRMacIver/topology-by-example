---
name: 'A space is strongly Choquet if an open set and its complement are strongly Choquet'
kind: general
concerns:
  properties: [strongly-choquet]
status: lean
lean: TopologyByExample.BranchHedgehog.Choquet.open_part
---
## Statement

Let $U$ be an open subset of a space $X$. If $U$ and $X\setminus U$
are both [strongly Choquet](../properties/strongly-choquet.md) as
subspaces, then $X$ is strongly Choquet.

## Proof

Every nonempty closed set $A$ either has a nonempty relatively
open part $A\cap U$ in $U$ or lies entirely in $X\setminus U$.
The [gluing theorem](strong-choquet-gluing.md) applies.
$\blacksquare$
