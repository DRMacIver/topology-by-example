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

Since $X$ is nonempty, we may choose $x_0 \in X$. The map $e : Y \to X \times Y$, $e(y) = (x_0, y)$, is an [embedding](second-factor-embeds-in-product.md). So $Y$ is completely normal, by the theorem that [subspaces of completely normal spaces are completely normal](subspace-completely-normal.md). $\blacksquare$

The converse fails: the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is [completely normal](../spaces/sorgenfrey-line/completely-normal.md), but its square, the [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md), is [not normal](../spaces/sorgenfrey-plane/normal.md), hence [not completely normal](completely-normal-implies-normal.md).
