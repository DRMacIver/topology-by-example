---
name: P-spaces of pointwise countable type are of countable type
kind: implication
hypotheses: [p-space, pointwise-countable-type]
conclusion: countable-type
status: lean
lean: TopologyByExample.PointwiseCountableType.countableType_of_pSpace
---
## Statement

Every [P-space](../properties/p-space.md)
[of pointwise countable type](../properties/pointwise-countable-type.md)
is [of countable type](../properties/countable-type.md).

## Proof

The [compact open neighbourhoods](pointwise-countable-type-p-space-compact-open.md)
cover the space. Apply the [compact open cover theorem](compact-open-cover-countable-type.md). $\blacksquare$
