---
name: A simultaneous obstruction for filters refining ordinary convergence
kind: general
concerns:
  properties: [sequential, countable-tightness, admits-topological-group-structure]
status: lean
lean: TopologyByExample.FrechetGap.filter_obstruction
---
## Statement

Let $p$ be a filter on $\mathbb N$ containing every tail and
$q$ any proper filter on $\mathbb N$. On the
[coherent gap example](coherent-gap-example.md) every set containing
all [limits along $p$](filter-tests-countable-tightness.md) of its sequences is closed. The example embeds
in no topological group in which closedness is detected in this way
by $q$.

## Proof

Ordinary convergence implies convergence along $p$, so sequentiality
gives the first assertion. The proposed group would be
[countably tight by the filter test](filter-tests-countable-tightness.md).
The [group embedding obstruction](gap-wedge-group-obstruction.md)
rules this out. $\blacksquare$
