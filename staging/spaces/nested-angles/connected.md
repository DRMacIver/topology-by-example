---
value: true
status: lean
lean: TopologyByExample.NestedAngles.preconnectedSpace
---
Let $A = \bigcup_{n \ge 1} (S_n \cup H_n)$ be the union of the angles. Each $S_n$ and each $H_n$ is
convex, and $S_n$ and $H_n$ share the point $(n, 1/(n + 1))$, so each angle $S_n \cup H_n$ is
connected. All the angles contain $a$, so their union $A$ is connected.

Every point $(x, 0)$ of the axis lies in the closure of $A$: for all $n \ge x$ the point
$(x, 1/(n + 1))$ lies on $H_n$, and these points converge to $(x, 0)$. So
$A \subseteq X \subseteq \overline{A}$, and $X$ is connected, by the theorem that
[a set lying between a connected set and its closure is connected](../../theorems/preconnected-between-closure.md).
$\blacksquare$
