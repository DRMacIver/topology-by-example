---
name: 'Every nonempty open part of the square maps continuously onto Baire space'
order: 3
status: lean
lean: TopologyByExample.NodecOrbit.example_onto
---
## Statement

Let $X$ be [the space](../index.md). Every nonempty open subspace of $X^2$
maps continuously onto [Baire space](../../baire-space/index.md)
$\mathbb N^{\mathbb N}$.

## Proof

Use the [pair code on tails](../../../theorems/boolean-patches-onto-baire.md)
with both factors equal to $X$. $\blacksquare$

In particular no nonempty open subspace of $X^2$ is
[projectively Menger](../../../properties/projectively-menger.md), since
the separable metrizable space $\mathbb N^{\mathbb N}$ is not Menger. For in row $n$, cover it by $\{f:f(n)\lt m\}$ for
$m\in\mathbb N$. Taking the pointwise maxima of finitely many
selected bounds per row, with $0$ on empty rows, gives a sequence
missed by the selection.
