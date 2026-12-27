---
name: 'Countable compactness and countable lower bounds'
order: 18
status: lean
lean: TopologyByExample.RayPowers.countably_compact_iff
---
## Statement

The power $X$ is [countably compact](../../../properties/countably-compact.md)
if and only if every countable subset of $A$ is bounded below.

## Proof

*Lower bounds suffice.* Every sequence converges to a
[coordinatewise lower bound](limits.md), so the space is sequentially
compact and hence [countably compact](../../../theorems/sequentially-compact-implies-countably-compact.md).

*Countable compactness gives lower bounds.* If $S\subseteq A$ is a
countable subset without a lower bound, fix $i\in I$ and use the
cover by $\{x\mid x_i\ge a\}$ for $a\in S$. In any nonempty finite
selection take the smallest selected endpoint. A constant function
below this endpoint, available since $S$ has no lower bound, is missed. $\blacksquare$
