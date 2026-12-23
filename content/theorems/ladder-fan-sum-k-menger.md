---
name: Adding the diamond ladder fan to a k-Menger space
kind: general
axioms: [diamond]
concerns:
  properties: [k-menger]
  spaces: [ladder-fan]
  operators: [sum]
status: lean
lean: TopologyByExample.LadderFan.sum_kMenger
---
## Statement

Assume [diamond](../axioms/diamond.md). If $Y$ is [$k$-Menger](../properties/k-menger.md), then the [disjoint
sum](../operators/sum.md) of the [diamond ladder fan](../spaces/ladder-fan/index.md) and $Y$ is $k$-Menger.

## Proof

The [compact sets of the fan are captured](../spaces/ladder-fan/results/captured-compact-sets.md). So the claim follows
from the [general result about such spaces](captured-compact-sets-sum-k-menger.md). $\blacksquare$
