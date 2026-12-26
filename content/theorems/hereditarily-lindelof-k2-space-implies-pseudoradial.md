---
name: Hereditarily Lindelöf compactly generated spaces are pseudoradial
kind: implication
hypotheses: [hereditarily-lindelof, k2-space]
conclusion: pseudoradial
status: lean
lean: TopologyByExample.RadialMore.Pseudo.of_hereditarilyLindelof
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[compactly generated](../properties/k2-space.md) space is
[pseudoradial](../properties/pseudoradial.md).

## Proof

Every compact subspace is
[sequentially compact](compact-hereditarily-lindelof-implies-sequentially-compact.md).
Conversely, a sequentially compact subspace is
[countably compact](sequentially-compact-implies-countably-compact.md)
and Lindelöf, hence [compact](lindelof-countably-compact-implies-compact.md).
Thus compactness and sequential compactness agree on all subspaces.
The [compact subspace criterion](pseudoradial-compact-subspace-tests.md)
gives pseudoradiality. $\blacksquare$
