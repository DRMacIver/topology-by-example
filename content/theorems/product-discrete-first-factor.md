---
name: If a product is discrete and its second factor is nonempty, its first factor is discrete
kind: transfer
operator: product
clauses:
  - [~result.discrete, arg1.discrete]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.discreteTopology_of_prod_left
lean_proof: "fun _ ↦ TopologyByExample.discreteTopology_of_prod_left (Y := Y)"
---
## Statement

If $X \times Y$ is [discrete](../properties/discrete.md) and $Y$ is nonempty, then $X$ is discrete.

## Proof

Since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $x \mapsto (x, y_0)$ is [an embedding of $X$ into $X \times Y$](first-factor-embeds-in-product.md), so $X$ is homeomorphic to a subspace of $X \times Y$. A subspace of a discrete space is discrete: every subset $A$ of the subspace $S$ equals $A \cap S$, with $A$ open in the space. $\blacksquare$

The hypothesis that $Y$ is nonempty is needed: $X \times \emptyset$ is empty, and so discrete, whatever $X$ is.
