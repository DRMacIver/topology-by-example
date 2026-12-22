---
value: true
status: lean
lean: TopologyByExample.IsolatedLimitCopies.kMenger
---
By the [theorem on covers](../../theorems/copies-with-limit-compact-covers.md) it suffices that $Z=J\sqcup T$ is
ω-Menger.

*The Menger game on $J$.* We describe a winning strategy for the second player. Let $\mathcal V$ be an open cover of
$J$. For each $x\in J$ choose $V_x\in\mathcal V$ containing $x$ and a Euclidean open set $N_x\ni x$ with
$N_x\setminus V_x$ countable. Finitely many $N_x$ cover $[0,1]$. So the corresponding finitely many sets $V_x$ cover
all but countably many points of $J$. In the first round the second player selects these sets. This fixes a sequence
$d_0,d_1,\dots$ containing all points not yet covered. In round $n$ she also selects a member of the current cover
containing each of $d_0,\dots,d_n$. The selected sets cover $J$.

*The sum.* The space $T$ is a Lindelöf P-space, so it
[is ω-Rothberger](../../theorems/lindelof-p-space-implies-omega-rothberger.md) and hence ω-Menger. Since $J$ is
strategically Menger, the sum $J\sqcup T$ [is ω-Menger](../../theorems/sum-strategic-omega-selection.md). $\blacksquare$
