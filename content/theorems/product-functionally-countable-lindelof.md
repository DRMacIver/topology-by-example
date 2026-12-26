---
name: Functional countability of Lindelöf products
kind: transfer
operator: product
clauses:
  - [~arg1.functionally-countable, ~arg2.functionally-countable, ~result.lindelof, result.functionally-countable]
lean_proof: >-
  fun h k l ↦ letI := l; TopologyByExample.FunctionallyCountable.prod_lindelof h k
status: lean
lean: TopologyByExample.FunctionallyCountable.prod_lindelof
---
## Statement

If $X$ and $Y$ are [functionally countable](../properties/functionally-countable.md) and $X\times Y$ is
[Lindelöf](../properties/lindelof.md), then $X\times Y$ is functionally countable.

## Proof

Given continuous $f\colon X\times Y\to\mathbb R$, choose a
[countable set $D$ distinguishing its sections](lindelof-product-countably-many-tests.md).
There are only [countably many tuples](functionally-countable-joint-images.md)
$(f(x,d))_{d\in D}$, hence countably many distinct sections $f(x,\cdot)$.
Each has countable range by functional countability of $Y$.
Their ranges cover that of $f$. $\blacksquare$
