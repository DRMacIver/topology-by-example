---
name: 'Convergence in the bidual'
order: 6
status: lean
lean: TopologyByExample.Leptin.convergence
---
## Statement

Under the [evaluation bijection](bidual.md) the bidual has the
product topology of the discrete row groups. A net converges
exactly when it eventually agrees with the limit in each whole
row, with the stage allowed to depend on the row.

## Proof

*Eventual agreement implies convergence.* Any compact set of
characters uses only [finitely many active rows](active-rows.md).
The arrays eventually agree with the proposed limit on all of them,
hence their evaluations agree on that compact set. This gives
compact-open convergence.

*Convergence implies eventual agreement.* For any given row use
the open neighbourhood prescribing its [whole row of signs](bidual.md). $\blacksquare$
