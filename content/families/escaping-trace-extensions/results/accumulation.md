---
name: 'Accumulation of infinite sets of integers'
order: 7
status: lean
lean: TopologyByExample.EscapingTraces.Data.accumulates
---
## Statement

For every infinite $S\subseteq\mathbb N$ some point of $Y$
has infinitely many members of $S$ in every neighbourhood.

## Proof

Choose $i$ with $S\cap F_i$ infinite.
A [limit of the increasing enumeration of $F_i$](convergence.md)
has the required property. $\blacksquare$
