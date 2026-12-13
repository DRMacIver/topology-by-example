---
name: Every hereditarily separable space has countable extent
kind: implication
hypotheses: [hereditarily-separable]
conclusion: countable-extent
status: lean
lean: TopologyByExample.SizeTwoGapResolutions.countableExtent_of_hereditarilySeparable
---
## Statement

Every [hereditarily separable](../properties/hereditarily-separable.md) space has [countable extent](../properties/countable-extent.md).

## Proof

Any closed discrete subset $S$ is both separable and discrete; a dense subset of a discrete space must equal the whole space, so $S$ is countable. $\blacksquare$
