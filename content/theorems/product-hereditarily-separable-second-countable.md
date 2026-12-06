---
name: Product of a hereditarily separable space with a second-countable space is hereditarily separable
kind: transfer
operator: product
clauses:
  - [~arg1.hereditarily-separable, ~arg2.second-countable, result.hereditarily-separable]
  - [~arg1.second-countable, ~arg2.hereditarily-separable, result.hereditarily-separable]
status: lean
lean: TopologyByExample.CompactHausdorff.product_hereditarilySeparable_of_secondCountable_right
lean_proof: "⟨fun _ _ ↦ TopologyByExample.CompactHausdorff.product_hereditarilySeparable_of_secondCountable_right, fun _ _ ↦ TopologyByExample.CompactHausdorff.product_hereditarilySeparable_of_secondCountable_left⟩"
---
## Statement

If one factor of a [product](../operators/product.md) $X \times Y$ is [hereditarily separable](../properties/hereditarily-separable.md) and the other is [second countable](../properties/second-countable.md), then $X \times Y$ is hereditarily separable.

## Proof

Given $S \subseteq X \times Y$ and a countable basis $\mathcal{B}$ for $Y$, for each $B \in \mathcal{B}$ the first projection of $S \cap (X \times B)$ is a subspace of $X$ and thus admits a countable dense subset; lifting each point back into $S \cap (X \times B)$ and taking the union over $B \in \mathcal{B}$ gives a countable dense subset of $S$. The symmetric case follows identically. $\blacksquare$
