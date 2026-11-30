---
name: If a product is separable and its first factor is nonempty, its second factor is separable
kind: transfer
operator: product
clauses:
  - [~result.separable, arg2.separable]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.separableSpace_of_prod_right
lean_proof: "fun _ ↦ TopologyByExample.separableSpace_of_prod_right (X := X)"
---
## Statement

If $X \times Y$ is [separable](../properties/separable.md) and $X$ is nonempty, then $Y$ is separable.

## Proof

Let $D$ be a countable dense subset of $X \times Y$ and let $\pi : X \times Y \to Y$ be the projection. The set $\pi(D)$ is countable. We show that it is dense. Let $V$ be a nonempty open subset of $Y$. Since $X$ is nonempty, $X \times V$ is a nonempty open subset of $X \times Y$, so it contains a point $d$ of $D$, and then $\pi(d) \in V \cap \pi(D)$. $\blacksquare$

The hypothesis that $X$ is nonempty is needed: $\emptyset \times Y$ is empty, and so separable, whatever $Y$ is.
