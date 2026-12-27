---
name: 'A point-countable basis'
order: 3
status: lean
lean: TopologyByExample.MooreGraphs.Data.point_countable
---
## Statement

There is a basis such that each point belongs to only countably
many of its members.

## Proof

Take all cells $U_k(p)$. At a fixed $k$ a vertex belongs only
to its own cell. An edge belongs at most to its own cell and
the two cells at its endpoints. Take the countable union over $k$. $\blacksquare$
