---
name: Products of two Euclidean subspaces embed in Euclidean space
kind: transfer
operator: product
clauses:
  - [~arg1.embeddable-in-euclidean-space, ~arg2.embeddable-in-euclidean-space, result.embeddable-in-euclidean-space]
conditions: []
axioms: []
status: lean
lean: TopologyByExample.EuclideanEmbeddable.prod
---
## Statement

If $X$ and $Y$ embed in Euclidean space, then so does $X \times Y$.

## Proof

Take the product of embeddings into $\mathbb{R}^m$ and $\mathbb{R}^n$.
The product map is an embedding into $\mathbb{R}^{m+n}$ since products of
open sets form a base for the product topology. $\blacksquare$
