---
name: 'Countably compact spaces are countably pracompact'
kind: implication
hypotheses: [countably-compact]
conclusion: countably-pracompact
status: lean
lean: TopologyByExample.CountablyPracompactSpace.of_countablyCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md) space
is [countably pracompact](../properties/countably-pracompact.md).

## Proof

Every sequence has a cluster point, so take the entire space as the dense set. $\blacksquare$
