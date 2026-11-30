---
name: If a product is second countable and its second factor is nonempty, its first factor is second countable
kind: transfer
operator: product
clauses:
  - [~result.second-countable, arg1.second-countable]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.secondCountableTopology_of_prod_left
lean_proof: "fun _ ↦ TopologyByExample.secondCountableTopology_of_prod_left (Y := Y)"
---
## Statement

If $X \times Y$ is [second countable](../properties/second-countable.md) and $Y$ is nonempty, then $X$ is second countable.

## Proof

Since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $x \mapsto (x, y_0)$ is [an embedding of $X$ into $X \times Y$](first-factor-embeds-in-product.md), so $X$ is homeomorphic to a subspace of $X \times Y$. A subspace of a second countable space is second countable: if $\mathcal{B}$ is a countable base of the space, the sets $B \cap S$ with $B \in \mathcal{B}$ form a base of the subspace $S$. $\blacksquare$

The hypothesis that $Y$ is nonempty is needed: $X \times \emptyset$ is empty, and so second countable, whatever $X$ is.
