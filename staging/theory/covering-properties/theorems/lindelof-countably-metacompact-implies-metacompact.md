---
name: Lindelof and Countably metacompact implies metacompact
kind: implication
hypotheses: [lindelof, countably-metacompact]
conclusion: metacompact
status: lean
lean: TopologyByExample.metacompactSpace_of_lindelofSpace_of_countablyMetacompactSpace
---
## Statement

Every space that is [lindelof](../properties/lindelof.md) and [countably metacompact](../properties/countably-metacompact.md) is [metacompact](../properties/metacompact.md).

## Proof

Choose a countable subcover and then its point-finite open refinement. This also refines the original cover. $\blacksquare$
