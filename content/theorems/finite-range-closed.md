---
name: The principal evaluations form a closed set
kind: general
concerns:
  properties: [t2, metrizable]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.isClosed_points
---
## Statement

For any label set $A$, the principal evaluations $D_A$ are closed
in the [finite-range function space](../spaces/finite-range-evaluations/index.md)
$X_A$.

## Proof

Distinct evaluations have uniform distance one, so they form a
closed set in the uniform metric. At any point of the complement
a sufficiently small uniform ball therefore misses them all and is
open in $X_A$. $\blacksquare$
