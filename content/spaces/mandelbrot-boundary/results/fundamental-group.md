---
name: 'Uncountable fundamental group'
status: lean
lean: TopologyByExample.MandelbrotBoundary.uncountable_fundamentalGroup
order: 15
---
## Statement

For each $x\in B$, $\pi_1(B,x)$ is uncountable.

## Proof

The [compact](../compact.md) plane subspace $B$ is first countable and Hausdorff,
with [dimension at most one](../dim-at-most-one.md). It is path connected and locally
path connected as in the [small loop argument](../semilocally-simply-connected.md).

Thus the [countability criterion](../../../theorems/curve-countable-fundamental-group.md)
would give semilocal simple connectivity. This [fails](../semilocally-simply-connected.md). $\blacksquare$
