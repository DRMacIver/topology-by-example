---
name: Every colour fibre is a nonempty nowhere dense Gδ
status: lean
lean: TopologyByExample.ColourGraph.thin_fibre
order: 80
---
## Statement

For each $t\in[0,1]$ the points of colour $t$ form a nonempty
nowhere dense $G_\delta$ subset of the graph.

## Proof

The second projection is open. Each open rectangle meeting the
graph projects onto its entire vertical side by
[density of the colours](dense-colours.md). A fibre therefore
has empty interior since $[0,1]$ has no isolated points.
It is the inverse image of a closed $G_\delta$ singleton under
a continuous surjection, so it is nonempty, closed and $G_\delta$. $\blacksquare$
