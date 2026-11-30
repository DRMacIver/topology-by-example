---
name: If a product is perfectly normal and its first factor is nonempty, its second factor is perfectly normal
kind: transfer
operator: product
clauses:
  - [~result.perfectly-normal, arg2.perfectly-normal]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_prod_right
lean_proof: "fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_prod_right (X := X)"
---
## Statement

If $X \times Y$ is [perfectly normal](../properties/perfectly-normal.md) and $X$ is nonempty, then $Y$ is perfectly normal.

## Proof

Since $X$ is nonempty, we may choose $x_0 \in X$. The map $e : Y \to X \times Y$, $e(y) = (x_0, y)$, is an embedding: it is injective and continuous, and every open set $V \subseteq Y$ is the preimage of the open set $X \times V$, so the open sets of $Y$ are exactly the preimages of the open sets of $X \times Y$. So $Y$ is perfectly normal, by the theorem that [subspaces of perfectly normal spaces are perfectly normal](subspace-perfectly-normal.md). $\blacksquare$
