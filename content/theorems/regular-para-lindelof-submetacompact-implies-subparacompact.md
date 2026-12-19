---
name: Regular submetacompact para-Lindelöf spaces are subparacompact
kind: implication
hypotheses: [regular, para-lindelof, submetacompact]
conclusion: subparacompact
status: lean
lean: TopologyByExample.Burke.of_regular
references:
  - {source: nyikos-1978-two-problems, locator: "p. 468", note: "corollary of Burke's theorem"}
---
## Statement

Every [regular](../properties/regular.md) [para-Lindelöf](../properties/para-lindelof.md)
[submetacompact](../properties/submetacompact.md) space
is
[subparacompact](../properties/subparacompact.md).

## Proof

Given an open cover, use regularity to choose at each point an open
neighbourhood whose closure lies in a cover member. This gives a
[closed refinement](para-lindelof-submetacompact-closed-refinement.md)
by countably many locally finite families, and these give
[subparacompactness](locally-finite-closed-layers-imply-subparacompact.md). $\blacksquare$
