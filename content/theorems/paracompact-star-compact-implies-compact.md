---
name: 'Paracompact star-compact spaces are compact'
kind: implication
hypotheses: [paracompact, star-compact]
conclusion: compact
status: lean
lean: TopologyByExample.StarCover.StarCompact.compact_of_paracompact
---
## Statement

Every [paracompact](../properties/paracompact.md)
[star-compact](../properties/star-compact.md) space is
[compact](../properties/compact.md).

## Proof

Take a locally finite open refinement of the given open
cover. By [the local multiplicity criterion](family-star-small-local-multiplicity.md)
it has a finite subcover. Replace each member of this subcover by
an original member containing it. $\blacksquare$
