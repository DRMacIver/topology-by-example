---
value: true
status: lean
lean: TopologyByExample.IntervalLeaves.strategicKMenger
---
Apply the [theorem on strategies for finite sets](../../theorems/countable-errors-strategy.md) to $K=J$, the map $\pi$ and
the inclusion $s\colon J\to X$. Let $W$ be open and $y\in W\cap J$. Choose $V$ and $C_0$ for $W$ and $y$ as in the
definition of the topology, and let $C=(C_0\setminus\{y\})\cup(L_y\setminus W)$. This set is countable and does not contain
$y$. Let $x\in X$ with $\pi(x)\in V$, $x\notin C$ and $\pi(x)\notin C$. If $\pi(x)=y$, then $x=y$ or
$x\in L_y\setminus C$, and so $x\in W$. If $\pi(x)\ne y$, then $\pi(x)\in V\setminus C_0$, and so $x\in W$. So the
hypothesis of the theorem holds.

[Countable subsets of $X$ are closed](countable-sets-closed.md), so
[compact subsets are finite](../../theorems/countable-sets-closed-implies-anticompact.md). Now part 2 of the theorem
applies. $\blacksquare$
