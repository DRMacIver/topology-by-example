---
name: 'Lindelöf spaces are strongly star-Lindelöf'
kind: implication
hypotheses: [lindelof]
conclusion: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.of_lindelof
---
## Statement

Every [Lindelöf](../properties/lindelof.md) space
is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

Take a countable subcover by nonempty sets. One point from each set
suffices since the star of these points contains the whole subcover. $\blacksquare$
