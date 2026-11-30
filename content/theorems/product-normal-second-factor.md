---
name: If a product is normal and its first factor is nonempty, its second factor is normal
kind: transfer
operator: product
clauses:
  - [~result.normal, arg2.normal]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.normalSpace_of_normalSpace_prod_right
lean_proof: "fun _ ↦ TopologyByExample.normalSpace_of_normalSpace_prod_right (X := X)"
---
## Statement

If $X \times Y$ is [normal](../properties/normal.md) and $X$ is nonempty, then $Y$ is normal.

## Proof

Since $X$ is nonempty, we may choose $x_0 \in X$. The map $e : Y \to X \times Y$, $e(y) = (x_0, y)$, is continuous. The projection $\pi : X \times Y \to Y$ is continuous and $\pi(e(y)) = y$. So $Y$ is normal, by the theorem that [a retract of a normal space is normal](retract-normal.md). $\blacksquare$

The converse fails: the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is [completely normal](../spaces/sorgenfrey-line/completely-normal.md), hence [normal](completely-normal-implies-normal.md), but its square, the [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md), is [not normal](../spaces/sorgenfrey-plane/normal.md).
