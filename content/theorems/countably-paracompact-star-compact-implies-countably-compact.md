---
name: 'Countably paracompact star-compact spaces are countably compact'
kind: implication
hypotheses: [countably-paracompact, star-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.StarCover.StarCompact.countablyCompact_of_countablyParacompact
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[star-compact](../properties/star-compact.md) space is
[countably compact](../properties/countably-compact.md).

## Proof

Take a locally finite open refinement of the given countable open
cover. By [the local multiplicity criterion](family-star-small-local-multiplicity.md)
it has a finite subcover. Replace each member of this subcover by
an original member containing it. $\blacksquare$
