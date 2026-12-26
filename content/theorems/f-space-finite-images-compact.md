---
name: Finite real images of compact subsets of small F-spaces
kind: general
concerns:
  properties: [f-space, cardinality-less-than-2-to-c, compact]
status: lean
lean: TopologyByExample.FSpace.finite_image_of_compact
---
## Statement

Let $X$ be an [F-space](../properties/f-space.md) of
[cardinality less than $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md).
For every compact $K\subseteq X$ and every continuous $f:X\to\mathbb R$,
the image $f[K]$ is finite.

## Proof

Each open cover of $X$ has a finite subfamily covering $K$. The closures
of its members also cover $K$, so the
[finite image criterion](f-space-finite-images-closure-covers.md) applies.
$\blacksquare$
