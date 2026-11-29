---
name: Compact sets contain finitely many irrationals
status: lean
lean: TopologyByExample.RationalSequence.finite_inter_irrationals_of_isCompact
order: 7
---
## Statement

Every compact subset $K$ of the rational sequence topology contains only
finitely many irrationals.

## Proof

The set $K \cap P$ is a closed subset of $K$, since $P$ is
[closed](irrationals-closed-discrete.md), so it is compact. It is discrete, as a
subset of the discrete set $P$. A compact discrete space is finite: its
singletons form an open cover with no proper subcover. $\blacksquare$
