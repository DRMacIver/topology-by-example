---
name: Countable dimension of Stone–Čech compactifications of Euclidean subspaces
kind: general
concerns:
  properties: [embeddable-in-euclidean-space, countable-dimensional]
status: lean
lean: TopologyByExample.EuclideanEmbeddable.stoneCech_countableDimensional
---
## Statement

If $X$ [embeds in a Euclidean space](../properties/embeddable-in-euclidean-space.md),
then its [Stone–Čech compactification](../glossary/stone-cech-compactification.md)
is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

Take an embedding into $\mathbb R^n$. The $2^n$
[rationality patterns](rationality-patterns.md) of the coordinates
give a finite cover of $X$ by zero-dimensional subspaces.
Each piece is second countable, hence
[Lindelöf](second-countable-implies-lindelof.md).
The space $X$ is metrizable and therefore normal. The
[lifting theorem for finite covers](stone-cech-finite-zero-dimensional-cover.md)
now applies. $\blacksquare$
