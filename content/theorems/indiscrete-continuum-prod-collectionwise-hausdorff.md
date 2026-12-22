---
name: "Continuum indiscrete product is collectionwise Hausdorff"
kind: transfer
operator: indiscrete-continuum-prod
clauses:
  - [result.collectionwise-hausdorff]
status: lean
lean: TopologyByExample.IndiscreteProd.collectionwiseHausdorff
---
## Statement

For every topological space $X$, the [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X \times I_{\mathfrak{c}}$ is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Let $D \subseteq X \times I_{\mathfrak{c}}$ be a closed discrete subset. If $(x, i) \in D$, then since every
closed set in $X \times I_{\mathfrak{c}}$ is saturated along the indiscrete factor, $(x, j) \in D$ for
every $j$ in the nontrivial indiscrete factor. Choosing $j \neq i$, every open neighbourhood
of $(x, i)$ also contains $(x, j)$, contradicting discreteness of $D$. Thus $D = \emptyset$,
and the separation condition holds vacuously. $\blacksquare$
