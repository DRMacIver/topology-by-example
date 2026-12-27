---
name: 'Strongly star-Lindelöf spaces are star-Lindelöf'
kind: implication
hypotheses: [strongly-star-lindelof]
conclusion: star-lindelof
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.starLindelof
---
## Statement

Every [strongly star-Lindelöf](../properties/strongly-star-lindelof.md) space
is [star-Lindelöf](../properties/star-lindelof.md).

## Proof

Take countably many points whose star covers the space and select a
cover member through each. Every cover member containing one of these
points meets the selected union. $\blacksquare$
