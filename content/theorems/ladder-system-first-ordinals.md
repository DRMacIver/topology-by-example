---
name: 'Ladders at the countable limit ordinals'
kind: general
concerns:
  properties: [metrizable, pseudonormal, meta-lindelof]
status: lean
lean: TopologyByExample.LadderSystems.first_unseparated
---
## Statement

Take all the ordinals of countable cofinality below $\omega_1$ as
tips. For [labelled ladders](ladder-system-ordinals.md) on these
tips the entire system admits no simultaneous choice of disjoint
tails. The space is pseudonormal but not meta-Lindelöf.

## Proof

The tip set is [stationary](ladder-system-countable-limits.md),
so apply the [pressing down argument](ladder-system-stationarity.md).
Each bounded initial family is countable and thus
[admits disjoint tails](../families/ladder-systems/results/countable.md).
The [screening argument](ladder-system-screening.md) gives pseudonormality. $\blacksquare$
