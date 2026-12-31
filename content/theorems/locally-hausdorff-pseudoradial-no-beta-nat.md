---
name: Locally Hausdorff pseudoradial spaces exclude $\beta\mathbb N$
kind: implication
hypotheses: [pseudoradial, locally-hausdorff]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.RadialMore.Pseudo.no_beta_of_locallyHausdorff
---
## Statement

No [locally Hausdorff](../properties/locally-hausdorff.md)
[pseudoradial](../properties/pseudoradial.md) space
[contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

In such a space [every continuous image of a compact Hausdorff space
is sequentially compact](locally-hausdorff-pseudoradial-images.md).
The space $\beta\mathbb N$ is [compact](../spaces/stone-cech-naturals/compact.md)
and Hausdorff, but [fails sequential compactness](../spaces/stone-cech-naturals/sequentially-compact.md).
$\blacksquare$
