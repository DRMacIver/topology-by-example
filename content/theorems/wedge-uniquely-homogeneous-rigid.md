---
name: Marking a point of a uniquely homogeneous space by a rigid wedge
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.t1, ~arg1.uniquely-homogeneous, ~arg2.ultraconnected, ~arg2.nondegenerate, ~arg2.rigid, result.rigid]
exchange: true
status: lean
lean: TopologyByExample.ClosedPointWedge.rigid_of_unique
lean_proof: "fun hX hY hT hU hC hN hR ↦ by let := hX; let := hY; let := hT; let := hU; let := hC; let := hN; let := hR; exact TopologyByExample.ClosedPointWedge.rigid_of_unique"
---
## Statement

Suppose $X$ and $Y$ have [closed points](../properties/has-closed-point.md),
$X$ is [$T_1$](../properties/t1.md) and
[uniquely homogeneous](../properties/uniquely-homogeneous.md), and $Y$ is
[ultraconnected](../properties/ultraconnected.md) and
[rigid](../properties/rigid.md) with at least two points.
Then the [closed-point wedge](../operators/wedge.md) $X\vee Y$ is rigid.

The same holds with the two summands exchanged.

## Proof

Let $p$ be the point of attachment. The closed points of the wedge
are exactly the points of $X$. Indeed, $X$ is a closed $T_1$ subspace.
In $Y$ every singleton has $p$ in its closure by ultraconnectedness,
since $\{p\}$ is closed. Thus no point of $Y\setminus\{p\}$ is closed.

Consequently $X$ is invariant under every homeomorphism of the wedge.
So is $Y$, since it is the closure of the nonempty complement of $X$.
The common point $p$ is therefore fixed. On $X$ the identity is the
unique homeomorphism fixing $p$, and on $Y$ it is the only
homeomorphism.

Exchanging the two summands changes the wedge sum only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
