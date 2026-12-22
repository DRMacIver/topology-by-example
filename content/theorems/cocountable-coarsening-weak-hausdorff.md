---
name: Weak Hausdorffness of the cocountable coarsening forces countability
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~result.weak-hausdorff, arg1.countable]
status: lean
lean: TopologyByExample.CocountableAt.countable_of_weakHausdorff
lean_proof: "fun hc hm h ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.countable_of_weakHausdorff (p := Classical.choice)) h"
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md).
If its [cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ is [weak Hausdorff](../properties/weak-hausdorff.md),
then $X$ is [countable](../properties/countable.md).

## Proof

Every closed subset of $X$ is compact Hausdorff, so its image under
the continuous identity $X\to\mathcal{C}(X)$ is closed by weak Hausdorffness.
The two topologies coincide. In the metric topology singletons are
countable intersections of open balls, so the
[criterion for $G_\delta$ points](cocountable-coarsening-gdelta-points.md)
gives countability. $\blacksquare$
