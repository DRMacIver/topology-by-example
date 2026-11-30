---
value: false
status: lean
lean: TopologyByExample.OpenLongRay.not_paracompactSpace
---
The ray $C = \{x \in M : x \ge r_0\}$ is closed in $M$. If $M$ were paracompact, then so would be $C$,
since [closed subspaces of paracompact spaces are paracompact](../../theorems/closed-subspace-paracompact.md).
But $C$ [is countably compact](results/rays-countably-compact.md), so it would be compact, since
[paracompact countably compact spaces are compact](../../theorems/paracompact-countably-compact-implies-compact.md).
The subspace topology of $C$ is the order topology of its order, since it is a ray of $M$, and this
order has no greatest element; so $C$ is
[not compact](../../theorems/no-greatest-element-not-compact.md), a contradiction. $\blacksquare$
