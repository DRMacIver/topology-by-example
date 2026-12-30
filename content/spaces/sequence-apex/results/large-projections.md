---
name: 'Meeting large projections'
order: 2
status: lean
lean: TopologyByExample.SequenceApex.many
---
## Statement

Every $G_\delta$ subset of the strip whose label projection has
cardinality $\mathfrak c$ meets the graph in $\mathfrak c$ points.
In particular every horizontal line meets the graph densely in
the ordinary topology of the line.

## Proof

Given fewer than $\mathfrak c$ forbidden labels, also exclude
the countable set $D$. There remains a label in the projection.
Choose a point of the given $G_\delta$ at this label and two
sequences converging to it from $D\times H$, possible by density
and first countability. The second type of choice
[in the construction](../index.md) therefore applies, with its
$\mathfrak c$ repetitions occupying distinct labels.

For a nonempty open $U\subseteq C$, take $U\times\{t\}$.
Its projection $U$ contains a copy of Cantor space by fixing a
finite initial segment, so has cardinality $\mathfrak c$. $\blacksquare$
