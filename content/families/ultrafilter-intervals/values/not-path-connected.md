---
property: path-connected
value: false
status: lean
lean: TopologyByExample.UltrafilterIntervals.Domain.not_pathPreconnectedSpace
lean_proof: 'D.not_pathPreconnectedSpace'
---
Choose $(x,+,p)$ with $x\in U$. For any path, the inverse image of
this point is closed since
[unique sequential limits imply the $T_1$ axiom](../../../theorems/unique-sequential-limits-implies-t1.md)
and [limits here are unique](unique-sequential-limits.md).
It is also open. Otherwise some sequence of times outside it would
converge to a time in it, contrary to
[eventual constancy](../results/sequences.md) at $(x,+,p)$.
By connectedness of $[0,1]$, no path can join this point to the
ordinary $x$. $\blacksquare$
