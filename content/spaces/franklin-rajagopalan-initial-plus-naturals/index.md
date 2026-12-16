---
name: Sum of the initial part of the Franklin–Rajagopalan space and the countably infinite discrete space
aliases: []
construction:
  operator: sum
  args: [franklin-rajagopalan-initial, discrete-naturals]
lean:
  type: "TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ"
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle05
forms:
  subject: the sum of the initial part of the Franklin–Rajagopalan space and the countably infinite discrete space
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) $X_1 \sqcup \mathbb{N}$ of the
[initial part of the Franklin–Rajagopalan space](../franklin-rajagopalan-initial/index.md)
$X_1$ and the [countably infinite discrete space](../discrete-naturals/index.md)
$\mathbb{N}$.

## Description

Both summands are [separable](../franklin-rajagopalan-initial/separable.md),
[first countable](../franklin-rajagopalan-initial/first-countable.md),
[normal](../franklin-rajagopalan-initial/normal.md) and
[Hausdorff](../franklin-rajagopalan-initial/t2.md), so the sum is too, by the
theorems on the [sum](../../operators/sum.md) construction. The summand $X_1$ is
[not Lindelöf](../franklin-rajagopalan-initial/lindelof.md), so neither is the sum.
Whether $X_1$ is countably compact depends on the tower number, but $\mathbb{N}$ is
not countably compact, so the sum is neither countably compact nor sequentially
compact, in ZFC. So the sum is a separable, first countable, normal Hausdorff space
that is neither Lindelöf nor countably compact, and all of these values hold in ZFC.

Whether it is [completely normal](completely-normal.md) is an open question: it is
completely normal exactly when $X_1$ is.
