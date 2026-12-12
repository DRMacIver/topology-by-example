---
name: Hereditarily paracompact hyperconnected spaces are Noetherian
kind: implication
hypotheses: [hereditarily-paracompact, hyperconnected]
conclusion: noetherian
status: lean
lean: TopologyByExample.noetherianSpace_of_hereditarilyParacompactSpace_of_preirreducibleSpace
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md) [hyperconnected](../properties/hyperconnected.md) space is [Noetherian](../properties/noetherian.md).

## Proof

Each open subspace is hyperconnected, since its open sets are open in the whole space. It is also paracompact. In a nonempty hyperconnected space every neighbourhood of any point meets every nonempty open set. A locally finite open refinement of an open cover therefore has only finitely many nonempty members, giving a finite subcover of the original cover. Thus every open subspace is compact.

For an arbitrary subspace, extend each member of an open cover to an open set in the whole space. The union of the extensions is open and hence compact, so finitely many of them cover it. Restricting back to the subspace gives a finite subcover. $\blacksquare$
