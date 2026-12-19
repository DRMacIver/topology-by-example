---
value: true
status: lean
lean: TopologyByExample.DoubledTriangle.dimAtMostOneSpace
---
For a finite open cover, retain each vertex in just one member containing
it and remove it from the others. The resulting sets are still open.
Restrict to each closed edge and use the
[dimension bound for the interval](../unit-interval/dim-at-most-one.md)
to obtain an open shrinking of multiplicity at most two. At a vertex all
these shrinkings retain the vertex in the same member. Their unions over
the edges are therefore open in the quotient topology and have
multiplicity at most two. $\blacksquare$
