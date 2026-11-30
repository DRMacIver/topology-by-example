---
name: If a product is second countable and its first factor is nonempty, its second factor is second countable
kind: transfer
operator: product
clauses:
  - [~result.second-countable, arg2.second-countable]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.secondCountableTopology_of_prod_right
lean_proof: "fun _ ↦ TopologyByExample.secondCountableTopology_of_prod_right (X := X)"
---
## Statement

If $X \times Y$ is [second countable](../properties/second-countable.md) and $X$ is nonempty, then $Y$ is second countable.

## Proof

Since $X$ is nonempty, we may choose $x_0 \in X$. The map $y \mapsto (x_0, y)$ is [an embedding of $Y$ into $X \times Y$](second-factor-embeds-in-product.md), so $Y$ is homeomorphic to a subspace of $X \times Y$. A subspace of a second countable space is second countable: if $\mathcal{B}$ is a countable base of the space, the sets $B \cap S$ with $B \in \mathcal{B}$ form a base of the subspace $S$. $\blacksquare$

The hypothesis that $X$ is nonempty is needed: $\emptyset \times Y$ is empty, and so second countable, whatever $Y$ is.
