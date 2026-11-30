---
name: If a product is completely normal and its first factor is nonempty, its second factor is completely normal
kind: transfer
operator: product
clauses:
  - [~result.completely-normal, arg2.completely-normal]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_prod_right
lean_proof: "fun _ ↦ TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_prod_right (X := X)"
---
## Statement

If $X \times Y$ is [completely normal](../properties/completely-normal.md) and $X$ is nonempty, then $Y$ is completely normal.

## Proof

Since $X$ is nonempty, we may choose $x_0 \in X$. The map $e : Y \to X \times Y$, $e(y) = (x_0, y)$, is an embedding: it is injective and continuous, and every open set $V \subseteq Y$ is the preimage of the open set $X \times V$, so the open sets of $Y$ are exactly the preimages of the open sets of $X \times Y$. So $Y$ is completely normal, by the theorem that [subspaces of completely normal spaces are completely normal](subspace-completely-normal.md). $\blacksquare$
