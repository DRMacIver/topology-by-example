---
name: 'Weakly Lindelöf spaces are star-Lindelöf'
kind: implication
hypotheses: [weakly-lindelof]
conclusion: star-lindelof
status: lean
lean: TopologyByExample.StarCover.StarLindelof.of_weaklyLindelof
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md) space
is [star-Lindelöf](../properties/star-lindelof.md).

## Proof

Take a countable subfamily with dense union. Every point belongs to
some member of the cover, which meets the selected union by density. $\blacksquare$
