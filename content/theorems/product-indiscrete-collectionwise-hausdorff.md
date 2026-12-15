---
name: A product with an indiscrete second factor of at least two points is collectionwise Hausdorff
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, arg2.subsingleton, result.collectionwise-hausdorff]
status: lean
lean: TopologyByExample.collectionwiseHausdorffSpace_prod_of_indiscreteTopology
lean_proof: "fun _ ↦ or_iff_not_imp_left.2 fun h ↦ TopologyByExample.collectionwiseHausdorffSpace_prod_of_indiscreteTopology h"
---
## Statement

If $Y$ is [indiscrete](../properties/indiscrete.md) and has at least two points, then $X \times Y$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md), for every space $X$.

## Proof

We show that $X \times Y$ has no nonempty closed discrete subset, so that the condition on closed discrete sets holds vacuously.

Let $D$ be a closed discrete subset of $X \times Y$ and suppose $(x, y) \in D$. Choose $y' \ne y$ in $Y$. Since $Y$ is indiscrete, every open subset of $X \times Y$ is of the form $U \times Y$, so every open set containing $(x, y)$ contains $(x, y')$, and conversely. Hence every closed set containing $(x, y)$ contains $(x, y')$, and so $(x, y') \in D$. Because $D$ is discrete there is an open set $W$ with $W \cap D = \{(x, y)\}$. It contains $(x, y)$, so it contains $(x, y')$, which lies in $D$. This forces $(x, y') = (x, y)$, a contradiction. So $D$ is empty. $\blacksquare$

The hypothesis that $Y$ has two points is needed: a product $X \times Y$ with a one-point $Y$ is homeomorphic to $X$.
