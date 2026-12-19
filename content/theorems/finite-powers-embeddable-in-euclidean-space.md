---
name: Finite powers of Euclidean subspaces embed in Euclidean space
kind: general
concerns:
  properties: [finite, embeddable-in-euclidean-space]
status: lean
lean: TopologyByExample.EuclideanEmbeddable.finite_power
---
## Statement

Let $A$ be a finite set. If $Y$ [embeds in Euclidean space](../properties/embeddable-in-euclidean-space.md),
then so does $Y^A$.

## Proof

Given an embedding $Y\to\mathbb R^n$, applying it at each coordinate
embeds $Y^A$ into $(\mathbb R^n)^A$, since basic open sets in a product
are determined by open conditions on finitely many coordinates.
Listing the $n$ coordinates for every element of $A$ identifies this
last product with $\mathbb R^{n|A|}$. $\blacksquare$
