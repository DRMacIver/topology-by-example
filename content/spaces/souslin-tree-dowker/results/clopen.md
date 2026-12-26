---
name: Clopen basic neighbourhoods
status: lean
lean: TopologyByExample.SouslinDowker.Point.clopen_basic
---
## Statement

Each $U(p,m)$ is clopen.

## Proof

These sets are open by the [local base argument](basis.md). For a point
outside $U(p,m)$, separate it from $p$ by [disjoint basic sets](../t2.md).
This avoids all but finitely many blocks. Each remaining block is a finite
union of earlier basic sets. Inducting on the centre and taking a sufficiently
small basic neighbourhood avoids all of them at once. $\blacksquare$
