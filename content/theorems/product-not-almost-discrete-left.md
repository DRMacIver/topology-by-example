---
name: Products of non-discrete spaces with nontrivial spaces are not almost discrete
kind: transfer
operator: product
conditions: [arg2.nontrivial]
clauses:
  - [arg1.discrete, ~result.almost-discrete]
status: lean
lean: TopologyByExample.GapTransfers.not_almostDiscreteSpace_prod_left
lean_proof: "fun h ↦ by by_contra h'; exact TopologyByExample.GapTransfers.not_almostDiscreteSpace_prod_left h' h"
---
## Statement

If $X$ is not [discrete](../properties/discrete.md) and $Y$ has at least two points, then the [product](../operators/product.md) $X \times Y$ is not [almost discrete](../properties/almost-discrete.md).

## Proof

If $x \in X$ is not isolated and $y_1 \neq y_2$ in $Y$, then both $(x, y_1)$ and $(x, y_2)$ are non-isolated in $X \times Y$. $\blacksquare$
