---
name: Open partitions of T₁ spaces of countable extent
kind: general
concerns: {properties: [countable-extent, t1, open-components, open-path-components]}
status: lean
lean: TopologyByExample.DispersionComponents.extent_partition
---
## Statement

Every locally constant function on a [T₁](../properties/t1.md) space of
[countable extent](../properties/countable-extent.md) has countable range.
Equivalently, every partition into nonempty open sets is countable. This
applies in particular to the components when the space has
[open components](../properties/open-components.md), and to the path
components when it has [open path components](../properties/open-path-components.md).

## Proof

The nonempty fibres of a locally constant function give an open partition.
Conversely, the function sending a point to its part in an open partition
is locally constant.

Choose a representative in each part. The resulting set has no accumulation
point. Indeed, each representative has its part as a neighbourhood meeting
the set only there. At any other point delete the representative from its
part to get an open neighbourhood missing the set, using the T₁ axiom.
Thus countable extent makes the set of representatives countable. $\blacksquare$
