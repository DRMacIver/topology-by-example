---
name: Products of nonempty spaces reflect semimetrizability
kind: transfer
operator: product
clauses:
  - [~result.semimetrizable, arg1.semimetrizable]
  - [~result.semimetrizable, arg2.semimetrizable]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.SatX1.semi_of_prod_left
lean_proof: "⟨fun h ↦ @TopologyByExample.SatX1.semi_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.SatX1.semi_of_prod_right X Y _ _ _ h⟩"
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ is [semimetrizable](../properties/semimetrizable.md), then $X$ and $Y$ are both semimetrizable.

## Proof

Choose $y_0 \in Y$. The map $x \mapsto (x, y_0)$ embeds $X$ in $X \times Y$, and a subspace of a semimetrizable space is semimetrizable: restrict the symmetric distance, whose balls restrict to neighbourhood bases of the subspace. The argument for $Y$ is the same. $\blacksquare$

Together with [the theorem for products](product-semimetrizable.md), a product of nonempty spaces is semimetrizable if and only if both factors are.
