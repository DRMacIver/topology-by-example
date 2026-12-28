---
value: false
status: lean
lean: TopologyByExample.RefinedLimitLevel.not_connectedQuasicomponents
---
Each finite level is clopen, by the [continuity of the identity
to the product](submetrizable.md). It retains its product topology,
since it lies in $D$. It is connected because the one-point
compactifications of the plane and line are connected, each containing
a dense connected subspace.

A component meeting the limit level must stay in that level.
There $P$ is clopen, since $P\cup D$ and $X\setminus P$ are open
in $X$. Thus a point of $P$ and one of $L$ belong to different components.

On the other hand, every neighbourhood of any point of the limit
level meets all but finitely many finite levels. If a clopen set were
to separate two points of the limit level, the set and its complement
would both meet some connected finite level. Thus the limit level is
one quasicomponent. $\blacksquare$

In particular the components of $X$ are
[not all open](../../theorems/open-components-implies-connected-quasicomponents.md).
