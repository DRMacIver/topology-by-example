---
name: Rational and irrational colours give two ultraparacompact subspaces
status: lean
lean: TopologyByExample.ColourGraph.two_ultraparacompact_parts
order: 60
---
## Statement

Both the points of rational colour and those of irrational colour
form [ultraparacompact](../../../properties/ultraparacompact.md) subspaces of the graph.

## Proof

On the rational part of the interval, take open intervals with
irrational endpoints. Their traces are clopen and form a base.
Use rational endpoints on the irrational part. The two vertical
subspaces are thus second countable and zero-dimensional.
Apply the [ultraparacompactness theorem for graphs](../../../theorems/graph-over-small-baire-p-space-zero-dimensional-vertical.md)
to each, with the same horizontal base. $\blacksquare$
