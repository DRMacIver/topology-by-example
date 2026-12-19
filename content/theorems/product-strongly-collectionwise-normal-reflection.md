---
name: Strong collectionwise normality passes from a nonempty product to both factors
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
- [~result.strongly-collectionwise-normal, arg1.strongly-collectionwise-normal]
- [~result.strongly-collectionwise-normal, arg2.strongly-collectionwise-normal]
status: lean
lean: TopologyByExample.DiagonalRoots.left
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.DiagonalRoots.left (Y := Y),
  fun _ ↦ TopologyByExample.DiagonalRoots.right (X := X)⟩
---
## Statement

If the [product](../operators/product.md) $X\times Y$ is nonempty and
[strongly collectionwise normal](../properties/strongly-collectionwise-normal.md),
so are both factors.

## Proof

For either projection $\pi$ choose a continuous section $i$ by fixing
a point in the other factor. Given a neighbourhood $R$ of the diagonal
in the square of the factor, pull it back along $\pi\times\pi$.
Choose a diagonal neighbourhood $S$ in the square of the product with
$S\circ S\subseteq(\pi\times\pi)^{-1}(R)$. Then $(i\times i)^{-1}(S)$
is a diagonal neighbourhood whose relational square lies in $R$,
since $\pi i$ is the identity. $\blacksquare$
