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

Since $X$ is nonempty, we may choose $x_0 \in X$. The map $e : Y \to X \times Y$, $e(y) = (x_0, y)$, is an [embedding](second-factor-embeds-in-product.md). So $Y$ is perfectly normal, by the theorem that [subspaces of perfectly normal spaces are perfectly normal](subspace-perfectly-normal.md). $\blacksquare$

The converse fails: the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is [hereditarily Lindelöf](../spaces/sorgenfrey-line/hereditarily-lindelof.md) and regular, hence [perfectly normal](regular-hereditarily-lindelof-implies-perfectly-normal.md), but its square, the [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md), is [not normal](../spaces/sorgenfrey-plane/normal.md), hence not [perfectly normal](../properties/perfectly-normal.md).
