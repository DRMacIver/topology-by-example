---
name: 'Strongly Choquet $G_\delta$ spaces are completely Baire'
kind: implication
hypotheses: [gdelta-space, strongly-choquet]
conclusion: completely-baire
status: lean
lean: TopologyByExample.LuzinResolution.Choquet.completely_baire
---
## Statement

Every [strongly Choquet](../properties/strongly-choquet.md)
[$G_\delta$ space](../properties/gdelta-space.md) is
[completely Baire](../properties/completely-baire.md).

## Proof

Every closed subspace is a $G_\delta$ set and hence
[strongly Choquet](strongly-choquet-gdelta-subspaces.md).
It is therefore [Baire](strongly-choquet-implies-baire.md).
$\blacksquare$
