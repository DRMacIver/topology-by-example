---
name: Regular weakly Lindelöf P-spaces are Lindelöf
kind: implication
hypotheses: [regular, weakly-lindelof, p-space]
conclusion: lindelof
status: lean
lean: TopologyByExample.lindelof_of_regular_weaklyLindelof_pSpace
---
## Statement

Every [regular](../properties/regular.md)
[weakly Lindelöf](../properties/weakly-lindelof.md)
[P-space](../properties/p-space.md) is [Lindelöf](../properties/lindelof.md).

## Proof

Given an open cover, choose a closed neighbourhood of each point
inside a member of the cover by regularity. Their interiors form an
open cover, so countably many of the interiors have dense union.
The corresponding closed neighbourhoods have closed union by the
P-space property. Since their union is also dense, they cover the
space. Taking the original cover member chosen for each of them
gives a countable subcover. $\blacksquare$
