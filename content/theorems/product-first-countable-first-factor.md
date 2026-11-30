---
name: If a product is first countable and its second factor is nonempty, its first factor is first countable
kind: transfer
operator: product
clauses:
  - [~result.first-countable, arg1.first-countable]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.firstCountableTopology_of_prod_left
lean_proof: "fun _ ↦ TopologyByExample.firstCountableTopology_of_prod_left (Y := Y)"
---
## Statement

If $X \times Y$ is [first countable](../properties/first-countable.md) and $Y$ is nonempty, then $X$ is first countable.

## Proof

Since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $x \mapsto (x, y_0)$ is [an embedding of $X$ into $X \times Y$](first-factor-embeds-in-product.md), so $X$ is homeomorphic to a subspace of $X \times Y$. A subspace of a first countable space is first countable: if $\{N_n\}$ is a countable base of neighbourhoods of a point $p$ of the space and $p$ lies in the subspace $S$, the sets $N_n \cap S$ form a base of neighbourhoods of $p$ in $S$. $\blacksquare$

The hypothesis that $Y$ is nonempty is needed: $X \times \emptyset$ is empty, and so first countable, whatever $X$ is.
