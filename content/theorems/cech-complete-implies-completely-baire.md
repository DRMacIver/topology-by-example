---
name: Čech-complete spaces are completely Baire
kind: implication
hypotheses: [cech-complete]
conclusion: completely-baire
status: lean
lean: TopologyByExample.CompletelyBaire.of_cechComplete
---
## Statement

Every [Čech-complete](../properties/cech-complete.md) space is
[completely Baire](../properties/completely-baire.md).

## Proof

A Čech-complete space is a $G_\delta$ subspace of a compact Hausdorff
space. The latter is [completely Baire](weakly-locally-compact-regular-implies-completely-baire.md)
by regularity and compactness. Complete Baireness
[passes to $G_\delta$ subspaces](completely-baire-gdelta.md). $\blacksquare$
