---
name: Product of a sequential space with a compact Hausdorff first-countable space is sequential
kind: transfer
operator: product
clauses:
  - [~arg1.sequential, ~arg2.compact, ~arg2.t2, ~arg2.first-countable, result.sequential]
  - [~arg1.compact, ~arg1.t2, ~arg1.first-countable, ~arg2.sequential, result.sequential]
status: lean
lean: TopologyByExample.CompactHausdorff.product_sequential_of_compact_t2_firstCountable_right
lean_proof: "⟨fun _ _ _ _ ↦ TopologyByExample.CompactHausdorff.product_sequential_of_compact_t2_firstCountable_right, fun _ _ _ _ ↦ TopologyByExample.CompactHausdorff.product_sequential_of_compact_t2_firstCountable_left⟩"
---
## Statement

The [product](../operators/product.md) of a [sequential](../properties/sequential.md) space and a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [first-countable](../properties/first-countable.md) space is sequential.

## Proof

Let $S \subseteq X \times Y$ be sequentially closed and $(x_0, y_0) \in \overline{S}$, where $Y$ is compact Hausdorff first countable. For each neighbourhood $V_n$ in a countable basis at $y_0$, sequential compactness of $\overline{V_n}$ implies that the projection $\pi_1(S \cap (X \times \overline{V_n}))$ is sequentially closed, hence closed in $X$, so it contains $x_0$. Picking $y_n \in \overline{V_n}$ with $(x_0, y_n) \in S$ gives $(x_0, y_n) \to (x_0, y_0) \in S$. $\blacksquare$
