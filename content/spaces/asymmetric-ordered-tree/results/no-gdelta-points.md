---
name: 'No singleton is a $G_\delta$ set'
status: lean
lean: TopologyByExample.FilterTree.Asymmetric.no_gdelta
order: 1
---
## Statement

No singleton in the [asymmetric ordered tree](../index.md) is a
countable intersection of open sets.

## Proof

Take countably many open neighbourhoods of $s$. In each take a
basic star and record its left threshold. These countably many
countable ordinals have a countable upper bound $a$. Every one of
the neighbourhoods contains the set $C(sa)$ of all words beginning with $sa$, in
particular the point $sa\ne s$. $\blacksquare$
