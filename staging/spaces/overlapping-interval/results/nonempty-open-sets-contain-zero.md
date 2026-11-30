---
name: Every nonempty open set contains $0$
status: lean
lean: TopologyByExample.OverlappingInterval.zero_mem_of_isOpen
order: 2
---
## Statement

Every nonempty open subset of $X$ contains $0$.

## Proof

Let $U$ be open and $x \in U$. Since
[every open set is star-shaped about $0$](open-sets-star-shaped.md),
$0 = 0 \cdot x \in U$. $\blacksquare$
