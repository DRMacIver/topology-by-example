---
name: Adding the diamond ladder fan to a k-Lindelöf space
kind: general
axioms: [diamond]
concerns:
  properties: [k-lindelof]
  spaces: [ladder-fan]
  operators: [sum]
status: lean
lean: TopologyByExample.LadderFan.sum_kLindelof
---
## Statement

Assume [diamond](../axioms/diamond.md). If $Y$ is [$k$-Lindelöf](../properties/k-lindelof.md), then the [disjoint
sum](../operators/sum.md) of the [diamond ladder fan](../spaces/ladder-fan/index.md) and $Y$ is $k$-Lindelöf.

## Proof

The [compact sets of the fan are captured](../spaces/ladder-fan/results/captured-compact-sets.md). So the claim follows
from the [general result about such spaces](captured-compact-sets-sum-k-lindelof.md). $\blacksquare$
