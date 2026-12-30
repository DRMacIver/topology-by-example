---
name: Countable subcovers of clopen neighbourhoods in strongly paracompact spaces
kind: general
concerns: {properties: [strongly-paracompact]}
status: lean
lean: TopologyByExample.ColourGraph.countable_clopen
---
## Statement

Given any open cover of a [strongly paracompact](../properties/strongly-paracompact.md)
space and any point, countably many members of the cover suffice
to cover some clopen neighbourhood of that point.

## Proof

Take a star-finite open refinement. Starting from a member
containing the point, take all members reachable by a finite chain
of intersecting refinement members. There are countably many,
since each step offers only finitely many choices. Their union is
clopen, as its complement is the union of all remaining members.
Choose for each reachable member an original set containing it. $\blacksquare$
