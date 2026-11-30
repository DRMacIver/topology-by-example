---
name: If a product is discrete and its first factor is nonempty, its second factor is discrete
kind: transfer
operator: product
clauses:
  - [~result.discrete, arg2.discrete]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.discreteTopology_of_prod_right
lean_proof: "fun _ ↦ TopologyByExample.discreteTopology_of_prod_right (X := X)"
---
## Statement

If $X \times Y$ is [discrete](../properties/discrete.md) and $X$ is nonempty, then $Y$ is discrete.

## Proof

Since $X$ is nonempty, we may choose $x_0 \in X$. The map $y \mapsto (x_0, y)$ is [an embedding of $Y$ into $X \times Y$](second-factor-embeds-in-product.md), so $Y$ is homeomorphic to a subspace of $X \times Y$. A subspace of a discrete space is discrete: every subset $A$ of the subspace $S$ equals $A \cap S$, with $A$ open in the space. $\blacksquare$

The hypothesis that $X$ is nonempty is needed: $\emptyset \times Y$ is empty, and so discrete, whatever $Y$ is.
