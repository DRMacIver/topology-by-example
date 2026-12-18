---
name: Compact zero-dimensional locally orderable spaces are linearly orderable
kind: implication
hypotheses: [compact, locally-orderable, zero-dimensional]
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.linearlyOrderable_of_compact_zeroDimensional_locallyOrderable
---
## Statement

Every [compact](../properties/compact.md), [zero-dimensional](../properties/zero-dimensional.md)
and [locally orderable](../properties/locally-orderable.md) space is
[linearly orderable](../properties/linearly-orderable.md).

## Proof

Choose a clopen neighbourhood of each point inside an orderable
neighbourhood. Take a finite subcover and subtract from each member
the union of the preceding members. This gives a partition into finitely
many clopen sets, each a compact subspace of an ordered space.

Give each piece the restricted order and concatenate the orders.
Each open ray in this linear order is a union of whole pieces and at most
one open ray in a piece. It is therefore open in the original topology.
The identity into the order topology is now a continuous bijection
from a compact space to a Hausdorff space, hence a homeomorphism.
$\blacksquare$
