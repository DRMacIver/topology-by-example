---
name: Hereditarily paracompact spaces are paracompact
kind: implication
hypotheses:
- hereditarily-paracompact
conclusion: paracompact
status: lean
lean: TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md) space is [paracompact](../properties/paracompact.md).

## Proof

Apply hereditary paracompactness to the whole space as a subspace of itself. $\blacksquare$
