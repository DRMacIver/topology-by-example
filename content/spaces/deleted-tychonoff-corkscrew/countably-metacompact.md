---
value: true
status: lean
lean: TopologyByExample.DeletedTychonoffCorkscrew.countablyMetacompactSpace
---
For each $k \in \mathbb{N}$, let $T_k$ be the upper tail before gluing consisting of $a^+$
together with all quadrants $P_n$ for $n \ge -k$. The complement of $T_k$ consists of $a^-$
together with all quadrants $P_n$ for $n < -k$, which is open before gluing, so $T_k$ is closed.
Its image $B_k$ in the Tychonoff corkscrew is closed because the
[quotient map is closed](../tychonoff-corkscrew/regular.md).

Since $a^- \notin B_k$, the set $B_k$ is a closed subspace of both the Tychonoff corkscrew and
the deleted Tychonoff corkscrew. As a closed subspace of the
[countably metacompact Tychonoff corkscrew](../tychonoff-corkscrew/countably-metacompact.md),
each $B_k$ is countably metacompact, since
[closed subspaces of countably metacompact spaces are countably metacompact](../../theorems/closed-subspace-countably-metacompact.md).
The sets $B_k$ ($k \in \mathbb{N}$) form a countable closed cover of the deleted Tychonoff
corkscrew, so the space is countably metacompact because a
[countable closed cover by countably metacompact subspaces](../../theorems/countably-metacompact-countable-closed-cover.md)
yields a countably metacompact space. $\blacksquare$
