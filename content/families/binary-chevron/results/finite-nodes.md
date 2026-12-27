---
name: Countability of the finite nodes
status: lean
lean: TopologyByExample.BinaryChevron.countable_finite_nodes
order: 3
---
## Statement

The nodes $x$ with $D_x$ finite form a countable set.

## Proof

Each coordinate of such a node has finitely many predecessors. There are
only countably many such coordinates, since the number of predecessors
increases strictly along them. A finite node is determined by a finite
subset of these coordinates and an assignment of bits to that subset.
$\blacksquare$
