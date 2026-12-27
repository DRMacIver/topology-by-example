---
name: 'Para-Lindelöf star-Lindelöf spaces are Lindelöf'
kind: implication
hypotheses: [para-lindelof, star-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.StarCover.StarLindelof.lindelof_of_paraLindelof
---
## Statement

Every [para-Lindelöf](../properties/para-lindelof.md)
[star-Lindelöf](../properties/star-lindelof.md) space is
[Lindelöf](../properties/lindelof.md).

## Proof

Take a locally countable open refinement of the given open
cover. By [the local multiplicity criterion](family-star-small-local-multiplicity.md)
it has a countable subcover. Replace each member of this subcover by
an original member containing it. $\blacksquare$
