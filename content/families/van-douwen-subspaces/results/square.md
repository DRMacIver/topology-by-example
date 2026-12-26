---
name: Which subspaces have a KC square
order: 6
status: lean
lean: TopologyByExample.VanDouwen.kcSquare_iff_proper
---
## Statement

The subspace $S$ has a KC square if and only if $S\ne X$.

## Proof

*Proper subspaces have a KC square.* Their compact subsets are
[closed and Hausdorff](../values/kc-square.md).

*The full space has no KC square.* It is
[compact](../../../spaces/van-douwen-space/compact.md) and
[not Hausdorff](hausdorff.md). A
[compact space with a KC square](../../../theorems/compact-kc-square-implies-t2.md)
is Hausdorff. $\blacksquare$
