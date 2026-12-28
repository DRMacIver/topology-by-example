---
name: 'Selecting finitely many points per column'
order: 5
status: lean
lean: TopologyByExample.ColumnSequences.Data.finiteSelections
---
## Statement

For any finite selection $(D_n)$ the union $\bigcup_n D_n$ is
countable, closed and discrete.

## Proof

The union is countable by [countability of $Q$](bottom.md).
The [columns](columns.md) are Hausdorff, so each $D_n$ is closed
and discrete within $K_n$. The corresponding bands isolate its
points and exclude $D_n$ at each point of $K_n\setminus D_n$.
Each band misses every other column. Outside $Q$ the complement
of $Q$ is an open neighbourhood missing the selection. $\blacksquare$
