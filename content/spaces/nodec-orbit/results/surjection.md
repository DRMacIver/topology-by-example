---
name: 'Baire space as an image of every open part of the square'
order: 3
status: lean
lean: TopologyByExample.NodecOrbit.example_onto
---
## Statement

Every nonempty open subspace of $X^2$ maps continuously onto
$\mathbb N^{\mathbb N}$ and hence fails to be projectively Menger.

## Proof

Use the [pair code on tails](../../../theorems/boolean-patches-onto-baire.md)
with both factors equal to $X$. The image is the separable
metrizable [Baire space](../../baire-space/index.md), which is
not Menger. For in row $n$, cover it by $\{f:f(n)\lt m\}$ for
$m\in\mathbb N$. Taking the pointwise maxima of finitely many
selected bounds per row, with $0$ on empty rows, gives a branch
missed by the selection. $\blacksquare$
