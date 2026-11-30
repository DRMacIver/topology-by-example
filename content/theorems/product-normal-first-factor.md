---
name: If a product is normal and its second factor is nonempty, its first factor is normal
kind: transfer
operator: product
clauses:
  - [~result.normal, arg1.normal]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.normalSpace_of_normalSpace_prod_left
lean_proof: "fun _ ↦ TopologyByExample.normalSpace_of_normalSpace_prod_left (Y := Y)"
---
## Statement

If $X \times Y$ is [normal](../properties/normal.md) and $Y$ is nonempty, then $X$ is normal.

## Proof

Since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $e : X \to X \times Y$, $e(x) = (x, y_0)$, is continuous. The projection $\pi : X \times Y \to X$ is continuous and $\pi(e(x)) = x$. So $X$ is normal, by the theorem that [a retract of a normal space is normal](retract-normal.md). $\blacksquare$

The converse fails: the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is [completely normal](../spaces/sorgenfrey-line/completely-normal.md), hence [normal](completely-normal-implies-normal.md), but its square, the [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md), is [not normal](../spaces/sorgenfrey-plane/normal.md).
