---
name: Noetherian spaces are hereditarily paracompact
kind: implication
hypotheses: [noetherian]
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.hereditarilyParacompactSpace_of_noetherianSpace
---
## Statement

Every [Noetherian](../properties/noetherian.md) space is [hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

Each subspace is compact and hence [paracompact](compact-implies-paracompact.md). $\blacksquare$
