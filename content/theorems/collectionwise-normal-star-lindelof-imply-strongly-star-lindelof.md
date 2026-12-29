---
name: Strong star-Lindelöfness under collectionwise normality
kind: implication
hypotheses: [collectionwise-normal, star-lindelof]
conclusion: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.StarLindelof.strong_of_collectionwiseNormal
---
## Statement

A [collectionwise normal](../properties/collectionwise-normal.md)
[star-Lindelöf](../properties/star-lindelof.md) space is
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

Apply [the point selection argument](collectionwise-normal-family-star-point-star.md)
with countable subfamilies. $\blacksquare$
