---
name: 'Meta-Lindelöf strongly star-Lindelöf spaces are Lindelöf'
kind: implication
hypotheses: [meta-lindelof, strongly-star-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.lindelof
---
## Statement

A [meta-Lindelöf](../properties/meta-lindelof.md),
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md)
space is [Lindelöf](../properties/lindelof.md).

## Proof

Every open cover has a point-countable open refinement covering the
space, so [the point multiplicity criterion](point-star-small-refinements.md)
gives a countable subcover. $\blacksquare$
