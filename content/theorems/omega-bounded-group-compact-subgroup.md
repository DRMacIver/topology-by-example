---
name: 'Compact subgroups covering separable subspaces'
kind: general
concerns:
  properties: [omega-bounded, admits-topological-group-structure, compact, separable]
status: lean
lean: TopologyByExample.Alpha.CompactGroup.compact_hull
---
## Statement

Every [separable](../properties/separable.md) subspace of an
[$\omega$-bounded](../properties/omega-bounded.md)
[topological group](../properties/admits-topological-group-structure.md)
is contained in a [compact](../properties/compact.md) subgroup.

## Proof

Take a countable dense subset of the subspace. The subgroup generated
by that subset is countable, since its elements are finite words in the
generators and their inverses. Its closure contains the given subspace
and is compact by $\omega$-boundedness. Continuity of $(x,y)\mapsto xy^{-1}$
makes the closure a subgroup. $\blacksquare$
