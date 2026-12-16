---
name: Toronto ordinal spaces are discrete
kind: implication
hypotheses: [ordinal-space, toronto]
conclusion: discrete
status: lean
lean: TopologyByExample.TorontoSpace.discrete_of_ordinal
cross_ids:
  pi-base: [T000907]
---
## Statement

Every [ordinal space](../properties/ordinal-space.md) that is
[Toronto](../properties/toronto.md) is [discrete](../properties/discrete.md).

## Proof

Use a compatible well-order. The finite case follows since finite
Hausdorff spaces are discrete. In the infinite case omit the greatest
element if one exists. The remaining set still has the original
cardinality. Map each remaining point to its immediate successor in
the original order. These successors are distinct and isolated, since
each singleton is an interval open on the left and closed on the right,
and every initial segment with a last element is open in a well-order.
Thus the image is a discrete subspace of full cardinality and is
homeomorphic to the whole space. $\blacksquare$
