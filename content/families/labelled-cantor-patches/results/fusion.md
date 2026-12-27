---
name: 'Splitting on both coordinates'
order: 12
status: lean
lean: TopologyByExample.FibrePatches.fusion
---
## Statement

Let $S\subseteq C^2$ be uncountable, with every horizontal and
vertical section countable. There are two injections $g_b:C\to C$
such that $(g_0(t),g_1(t))\in\overline S$ for every $t\in C$.

## Proof

In any uncountable subset of $S$, all but countably many points
are condensation points of that subset. Indeed, take the union
of the intersections with basic opens meeting the subset countably.
We may choose two condensation points differing in both coordinates,
since the horizontal and vertical sections through the first
point are countable. Choose clopen rectangles about the two points
with disjoint first projections and disjoint second projections.
Each cuts out an uncountable subset.

Starting from $S$, repeat this splitting at each node of a binary
tree. For each $t\in C$ choose a pair in the intersection of the
nested compact closures along its branch. At the first split between
two branches the rectangles separate both coordinates, so each
coordinate of the chosen pairs gives an injection. $\blacksquare$
