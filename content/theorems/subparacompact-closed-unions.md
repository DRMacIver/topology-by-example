---
name: Countable closed unions of subparacompact spaces
kind: general
concerns: {properties: [subparacompact]}
status: lean
lean: TopologyByExample.SubparacompactSpace.of_closed_cover
---
## Statement

A countable union of closed [subparacompact](../properties/subparacompact.md)
subspaces is subparacompact.

## Proof

For a given open cover, restrict it to each closed subspace and take
a sequence of refining open covers there with multiplicity one at
each point at some stage. Use the [lifting construction](submetacompact-closed-unions.md)
to extend each cover to a refining open cover of the whole space.
At a point of the closed subspace only the lifts of members containing
that point can meet it. Thus multiplicity one is preserved. Enumerate
the countably many sequences together. $\blacksquare$
