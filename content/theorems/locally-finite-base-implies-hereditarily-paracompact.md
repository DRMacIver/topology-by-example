---
name: "Paracompact subspaces from a locally finite base"
kind: implication
hypotheses: [locally-finite-base]
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.HasLocallyFiniteBase.hereditarilyParacompact
---
## Statement

Every space with a [locally finite base](../properties/locally-finite-base.md)
is [hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

Intersecting the basic open sets with a subspace gives a locally
finite base of the subspace. This implies
[strong paracompactness](locally-finite-base-implies-strongly-paracompact.md)
and hence [paracompactness](strongly-paracompact-implies-paracompact.md). $\blacksquare$
