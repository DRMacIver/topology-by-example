---
name: Sequentiality of the cocountable coarsening forces countability
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~result.sequential, arg1.countable]
status: lean
lean: TopologyByExample.CocountableAt.countable_of_sequential
lean_proof: "fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.countable_of_sequential (p := Classical.choice)) h"
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md).
If its [cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ is [sequential](../properties/sequential.md),
then $X$ is [countable](../properties/countable.md).

## Proof

Apply the [criterion for maps from sequential spaces](cocountable-coarsening-maps.md)
to the identity of $\mathcal{C}(X)$. It gives continuity of the identity
$\mathcal{C}(X)\to X$. Thus singletons are countable intersections of
open sets in the coarsening, as in $X$. This
[forces countability](cocountable-coarsening-gdelta-points.md). $\blacksquare$
