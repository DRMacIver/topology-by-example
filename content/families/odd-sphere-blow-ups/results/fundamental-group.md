---
name: The fundamental group survives both operations
status: lean
lean: TopologyByExample.BlowUp.Examples.Handled.pi
order: 1
---
## Statement

At every point of $T$ the fundamental group is isomorphic to
the fundamental group of $|P|$.

## Proof

The [original manifold of pairs](../../../theorems/blow-up-around-group.md)
has the group of $|P|$. Removing the open simplex leaves a path
connected space by [radial retraction](../values/connected.md).
Removing the open product cell leaves the wedge of $S^{d-3}$
and $S^3$, simply connected since both sphere dimensions are at
least three. The summands are connected manifolds and hence
homogeneous by [local motions](../values/homogeneous.md).
The [first projection of the connected sum](../../../theorems/connected-sum-simple-second.md)
and then the [blow-down](../../../theorems/blow-up-fundamental-group.md)
each preserve the fundamental group. $\blacksquare$
