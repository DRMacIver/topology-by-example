---
name: Hereditarily paracompact Artinian spaces are Noetherian
kind: implication
hypotheses: [artinian, hereditarily-paracompact]
conclusion: noetherian
status: lean
lean: TopologyByExample.ArtinianSpace.noetherian_of_hereditarilyParacompact
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[Artinian](../properties/artinian.md) space is
[Noetherian](../properties/noetherian.md).

## Proof

Every subspace is paracompact and hence
[metacompact](paracompact-implies-metacompact.md), so it is
[submetacompact](metacompact-implies-submetacompact.md).
It is also [Artinian](subspace-artinian.md).
Thus [each subspace is compact](artinian-submetacompact-implies-compact.md),
as required. $\blacksquare$
