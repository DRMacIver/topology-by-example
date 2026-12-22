---
name: Completely normal products have an R₀ factor
kind: transfer
operator: product
clauses:
  - [~result.completely-normal, arg1.r0, arg2.r0]
lean_proof: fun _ ↦ TopologyByExample.ProductSeparation.one_r0
status: lean
lean: TopologyByExample.ProductSeparation.one_r0
---
## Statement

If $X\times Y$ is [completely normal](../properties/completely-normal.md),
at least one factor is [R₀](../properties/r0.md).

## Proof

Otherwise there are strict specialisations $x\leadsto x'$ in $X$ and
$y\leadsto y'$ in $Y$. In the product, neither of the points $(x',y)$
and $(x,y')$ lies in the closure of the other. Complete normality gives
them disjoint open neighbourhoods. Yet both neighbourhoods contain $(x,y)$.
