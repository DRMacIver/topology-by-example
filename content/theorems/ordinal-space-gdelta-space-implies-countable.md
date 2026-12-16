---
name: 'Ordinal $G_\delta$-spaces are countable'
kind: implication
hypotheses: [ordinal-space, gdelta-space]
conclusion: countable
status: lean
lean: TopologyByExample.OrdinalTopologySpace.countable_gdelta
cross_ids:
  pi-base: [T000495]
---
## Statement

Every [ordinal space](../properties/ordinal-space.md) in which [closed sets are $G_\delta$](../properties/gdelta-space.md) is countable.

## Proof

An uncountable ordinal contains the initial segment $[0,\omega_1)$,
where $\omega_1$ is the first uncountable ordinal. This segment is
countably compact, since each countable subset is bounded and lies
in a compact initial segment.

The property that all closed sets are $G_\delta$ passes to subspaces.
Thus the open set of successor ordinals in $[0,\omega_1)$ is a countable
union of closed subsets of the segment. Each is discrete and countably
compact, hence finite. This contradicts the uncountability of the
successor ordinals below $\omega_1$. $\blacksquare$
