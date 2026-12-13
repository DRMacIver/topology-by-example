---
name: Products of nontrivial spaces with non-discrete spaces are not almost discrete
kind: transfer
operator: product
conditions: [arg1.nontrivial]
clauses:
  - [arg2.discrete, ~result.almost-discrete]
status: lean
lean: TopologyByExample.GapTransfers.not_almostDiscreteSpace_prod_right
lean_proof: "fun h ↦ by by_contra h'; exact TopologyByExample.GapTransfers.not_almostDiscreteSpace_prod_right h' h"
---
## Statement

If $X$ has at least two points and $Y$ is not [discrete](../properties/discrete.md), then the [product](../operators/product.md) $X \times Y$ is not [almost discrete](../properties/almost-discrete.md).

## Proof

If $y \in Y$ is not isolated and $x_1 \neq x_2$ in $X$, then both $(x_1, y)$ and $(x_2, y)$ are non-isolated in $X \times Y$. $\blacksquare$
