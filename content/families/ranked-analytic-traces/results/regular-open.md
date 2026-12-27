---
name: 'Regular open sets are ordinary open'
order: 16
status: lean
lean: TopologyByExample.RankedTrace.old_regular_open
---
## Statement

Every regular open subset of $L(r)$ is open in the ordinary topology.

## Proof

If a regular open set contains a patch $U\setminus N$, its closure
contains $U$ by the [patch closure argument](regular-target.md).
The set itself is the interior of its closure, so contains $U$. $\blacksquare$
