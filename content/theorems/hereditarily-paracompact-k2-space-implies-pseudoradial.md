---
name: Hereditarily paracompact compactly generated spaces are pseudoradial
kind: implication
hypotheses: [hereditarily-paracompact, k2-space]
conclusion: pseudoradial
status: lean
lean: TopologyByExample.RadialMore.Pseudo.of_hereditarilyParacompact
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[compactly generated](../properties/k2-space.md) space is
[pseudoradial](../properties/pseudoradial.md).

## Proof

Every compact subspace is countably compact and hereditarily paracompact,
hence [sequentially compact](countably-compact-hereditarily-paracompact-implies-sequentially-compact.md).
Conversely, a sequentially compact subspace is
[countably compact](sequentially-compact-implies-countably-compact.md)
and paracompact, hence [compact](paracompact-countably-compact-implies-compact.md).
Thus compactness and sequential compactness agree on all subspaces.
The [compact subspace criterion](pseudoradial-compact-subspace-tests.md)
gives pseudoradiality. $\blacksquare$
