---
name: Finite-dimensional pseudoradial $R_0$ spaces exclude $\beta\mathbb N$
kind: implication
hypotheses: [pseudoradial, r0, finite-dimensional]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.RadialMore.Pseudo.no_beta_of_finiteDimensional
---
## Statement

No [finite-dimensional](../properties/finite-dimensional.md)
[pseudoradial](../properties/pseudoradial.md) [$R_0$](../properties/r0.md)
space [contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

Every countably compact subset of such a space is
[sequentially compact](pseudoradial-finite-dimensional-r0-countably-compact-subsets.md).
But $\beta\mathbb N$ is [compact](../spaces/stone-cech-naturals/compact.md)
and [fails sequential compactness](../spaces/stone-cech-naturals/sequentially-compact.md).
$\blacksquare$
