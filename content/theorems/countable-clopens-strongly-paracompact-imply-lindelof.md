---
name: Strongly paracompact spaces with countably many clopen sets are Lindelöf
kind: implication
hypotheses: [strongly-paracompact, countably-many-clopen-sets]
conclusion: lindelof
status: lean
lean: TopologyByExample.StronglyParacompactSpace.lindelof_of_countablyManyClopenSets
---
## Statement

Every [strongly paracompact](../properties/strongly-paracompact.md)
space with [countably many clopen sets](../properties/countably-many-clopen-sets.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

Every locally constant map has
[finite range](countable-clopens-locally-constant-finite.md), so the
[discrete image criterion](strongly-paracompact-discrete-images.md)
applies. $\blacksquare$
