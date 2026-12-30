---
name: Countably many non-isolated points suffice for disjoint refinements
kind: general
concerns: {properties: [zero-dimensional, ultraparacompact, hereditarily-paracompact]}
status: lean
lean: TopologyByExample.SubmaximalSpace.ultra_subspace_of_countable
---
## Statement

In a [zero-dimensional](../properties/zero-dimensional.md) space
with only countably many non-isolated points, every subspace is
[ultraparacompact](../properties/ultraparacompact.md).

## Proof

Take an open cover of the subspace. Points isolated in the whole space
remain isolated in the subspace, so it has at most countably many
non-isolated points. Traces of clopen sets give a base. For each
non-isolated point choose a clopen neighbourhood inside one cover
member. In this finite or countable list remove from each set all
its predecessors. This leaves disjoint open sets with unchanged
union, since each set has only finitely many predecessors.
Add the uncovered singletons, which are all open. $\blacksquare$
