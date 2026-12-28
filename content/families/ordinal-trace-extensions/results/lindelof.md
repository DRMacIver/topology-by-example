---
name: 'Lindelöf subspaces'
order: 2
status: lean
lean: TopologyByExample.CompactTraces.OrdinalData.lindelof_iff
---
## Statement

A subspace of $Y$ is Lindelöf if and only if it is countable.

## Proof

*From countability.* Choose one member of a given cover at
each point of the subspace.

*To countability.* Intersect the subspace with a cover of $Y$
by [countable open sets](../values/locally-countable.md).
A countable subcover expresses the subspace as a countable union
of countable sets. $\blacksquare$
