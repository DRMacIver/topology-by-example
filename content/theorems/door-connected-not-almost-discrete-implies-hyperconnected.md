---
name: 'Connected door spaces that are not almost discrete are hyperconnected'
kind: implication
hypotheses: [door, connected, ~almost-discrete]
conclusion: hyperconnected
status: lean
lean: TopologyByExample.DoorSpace.preirreducible_of_connected_not_almostDiscrete
cross_ids:
  pi-base: [T000701]
---
## Statement

Every connected door space that is not almost discrete is hyperconnected.

## Proof

Suppose $U,V$ are disjoint nonempty open sets. Neither is closed,
by connectedness. Each nonisolated point $x$ belongs to $\overline U$,
since otherwise $U\cup\{x\}$ would still fail to be closed, hence be
open, and subtracting $\overline U$ would isolate $x$. The same applies
to $V$, so no nonisolated point lies in either open set.

There is a nonisolated point since a discrete space has no nonclosed
sets. If $p,q$ are distinct nonisolated points, then $U\cup\{p\}$ and
$V\cup\{p\}$ both omit $q$ but their closures contain $q$, so both are open.
Their intersection isolates $p$. Thus there is exactly one nonisolated
point, contrary to the hypothesis. $\blacksquare$
