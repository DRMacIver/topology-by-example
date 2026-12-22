---
name: Products with an indiscrete space preserve collectionwise normality
kind: transfer
operator: product
clauses:
  - [~arg1.collectionwise-normal, ~arg2.indiscrete, result.collectionwise-normal]
  - [~arg2.collectionwise-normal, ~arg1.indiscrete, result.collectionwise-normal]
status: lean
lean: TopologyByExample.CollectionwiseNormalSpace.prod_indiscrete
lean_proof: >-
  ⟨fun _ _ ↦ TopologyByExample.CollectionwiseNormalSpace.prod_indiscrete,
  fun _ _ ↦ TopologyByExample.CollectionwiseNormalSpace.indiscrete_prod⟩
---
## Statement

The [product](../operators/product.md) of a
[collectionwise normal](../properties/collectionwise-normal.md) space
and an [indiscrete](../properties/indiscrete.md) space is collectionwise normal.

## Proof

Write the product as $X\times Y$, where $Y$ is indiscrete. If $Y$ is
empty the result is immediate. Otherwise fix $y\in Y$. Pull a discrete
family of closed sets back along $x\mapsto(x,y)$. The resulting family
in $X$ is closed and discrete, so it has pairwise disjoint open
expansions. Their preimages under projection onto $X$ are disjoint and
open. They contain the original sets because a closed set containing
$(x,z)$ contains $(x,y)$ for every $z\in Y$. $\blacksquare$
