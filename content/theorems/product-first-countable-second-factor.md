---
name: If a product is first countable and its first factor is nonempty, its second factor is first countable
kind: transfer
operator: product
clauses:
  - [~result.first-countable, arg2.first-countable]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.firstCountableTopology_of_prod_right
lean_proof: "fun _ ↦ TopologyByExample.firstCountableTopology_of_prod_right (X := X)"
---
## Statement

If $X \times Y$ is [first countable](../properties/first-countable.md) and $X$ is nonempty, then $Y$ is first countable.

## Proof

Since $X$ is nonempty, we may choose $x_0 \in X$. The map $y \mapsto (x_0, y)$ is [an embedding of $Y$ into $X \times Y$](second-factor-embeds-in-product.md), so $Y$ is homeomorphic to a subspace of $X \times Y$. A subspace of a first countable space is first countable: if $\{N_n\}$ is a countable base of neighbourhoods of a point $p$ of the space and $p$ lies in the subspace $S$, the sets $N_n \cap S$ form a base of neighbourhoods of $p$ in $S$. $\blacksquare$

The hypothesis that $X$ is nonempty is needed: $\emptyset \times Y$ is empty, and so first countable, whatever $Y$ is.
