---
name: If a product is completely normal and its second factor is nonempty, its first factor is completely normal
kind: transfer
operator: product
clauses:
  - [~result.completely-normal, arg1.completely-normal]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_prod_left
lean_proof: "fun _ ↦ TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_prod_left (Y := Y)"
---
## Statement

If $X \times Y$ is [completely normal](../properties/completely-normal.md) and $Y$ is nonempty, then $X$ is completely normal.

## Proof

Since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $e : X \to X \times Y$, $e(x) = (x, y_0)$, is an [embedding](first-factor-embeds-in-product.md). So $X$ is completely normal, by the theorem that [subspaces of completely normal spaces are completely normal](subspace-completely-normal.md). $\blacksquare$

The converse fails: the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is [completely normal](../spaces/sorgenfrey-line/completely-normal.md), but its square, the [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md), is [not normal](../spaces/sorgenfrey-plane/normal.md), hence [not completely normal](completely-normal-implies-normal.md).
