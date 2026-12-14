---
value: true
status: lean
lean: TopologyByExample.TwinTailedCircle.dimAtMostOneSpace
---
Given a finite open cover, assign each vertex to one member containing it and delete it from the others. On each closed edge refine the resulting cover by an open cover of order at most two, using the [dimension bound for an interval](../unit-interval/dim-at-most-one.md). Group the refining sets according to the original members containing them. At each vertex all incident edges use the same label, so the sets with each label glue to an open set of the graph. At most two labels occur at any point. $\blacksquare$
