---
name: 'An obstruction from countable partial transversals'
order: 19
when: [includes-countable]
status: lean
lean: TopologyByExample.TransversalFans.Data.IncludesCountable.not_weak
---
## Statement

If $K$ is infinite and every countable partial transversal
is present at its level, the fan admits no weakly uniform basis.

## Proof

For any cutoff $f$, choose an infinite partial transversal
at level $n$ on which $f\le n$ by the
[diagonal argument](../../../theorems/transversal-fan-diagonal.md).
Take a countably infinite subset $A$ of it and remove a point
to obtain $B$. Both $(n,A)$ and $(n,B)$ are nodes. Their
retained sets have infinite intersection $B$, contrary to the
[pair criterion](pair-cuts.md). $\blacksquare$
