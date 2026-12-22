---
name: A cocountable coarsening with Gδ points has countable underlying set
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~result.gdelta-points, arg1.countable]
status: lean
lean: TopologyByExample.CocountableAt.countable_of_gdelta
lean_proof: "fun h ↦ (TopologyByExample.CocountableAt.countable_of_gdelta (p := Classical.choice)) h"
---
## Statement

If the [cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ has [$G_\delta$ points](../properties/gdelta-points.md),
then $X$ is [countable](../properties/countable.md).

## Proof

If $X$ is empty there is nothing to show. Otherwise write the singleton
$\{p\}$ of the chosen point as a countable intersection of open sets
in the coarsening. Their complements are countable and cover
$X\setminus\{p\}$. $\blacksquare$
