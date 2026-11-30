---
name: If a product is perfectly normal and its second factor is nonempty, its first factor is perfectly normal
kind: transfer
operator: product
clauses:
  - [~result.perfectly-normal, arg1.perfectly-normal]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_prod_left
lean_proof: "fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_prod_left (Y := Y)"
---
## Statement

If $X \times Y$ is [perfectly normal](../properties/perfectly-normal.md) and $Y$ is nonempty, then $X$ is perfectly normal.

## Proof

Since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $e : X \to X \times Y$, $e(x) = (x, y_0)$, is an embedding: it is injective and continuous, and every open set $U \subseteq X$ is the preimage of the open set $U \times Y$, so the open sets of $X$ are exactly the preimages of the open sets of $X \times Y$. So $X$ is perfectly normal, by the theorem that [subspaces of perfectly normal spaces are perfectly normal](subspace-perfectly-normal.md). $\blacksquare$
