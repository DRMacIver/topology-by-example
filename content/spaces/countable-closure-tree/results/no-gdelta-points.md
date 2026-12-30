---
name: No singleton is a countable intersection of open sets
status: lean
lean: TopologyByExample.FilterTree.ClosureWords.no_gdelta
order: 1
---
## Statement

No word in the countable-closure tree is a $G_\delta$ point.

## Proof

At a word $s$ choose a basic star in each of countably many open
neighbourhoods. Their omitted label sets are countable. Choose
a letter $a$ outside their union, which is possible since the
interval is uncountable. Then the entire cone $C(sa)$ lies in the intersection. In
particular the intersection contains $sa\ne s$. $\blacksquare$
