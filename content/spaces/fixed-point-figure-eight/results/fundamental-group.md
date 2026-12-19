---
name: The fundamental group is free on two generators
order: 1
status: lean
lean: TopologyByExample.FixedFreeGroup.fundamentalGroup
---
## Statement

At every basepoint $y$ of the [enlarged figure-eight](../index.md),
the fundamental group $\pi_1(Y,y)$ is isomorphic to the free group
$F_2$ on two generators.

## Proof

The [two circles of the figure-eight](../../figure-eight/abelian-fundamental-group.md)
give free generators of $\pi_1(X,p)$. Indeed, cover $X$ by the two
open sets obtained by deleting a point other than $p$ from one circle
or the other. Each retracts by deformation onto the intact circle,
by contracting the remaining open arc to $p$. The intersection
contracts to $p$ by contracting both arcs. The van Kampen theorem
therefore gives the free product $\mathbb{Z}*\mathbb{Z}$.

The [central inclusion induces an isomorphism](../../../theorems/pointed-cocountable-copies-fundamental-groups.md)
from $\pi_1(X,p)$ to $\pi_1(Y,p)$. Since $Y$ is
[path connected](../path-connected.md), changing the basepoint gives
the same conclusion at $y$. $\blacksquare$
