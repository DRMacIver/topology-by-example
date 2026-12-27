---
name: 'Uncountable rational first homology'
status: lean
lean: TopologyByExample.MandelbrotBoundary.uncountable_rat_firstHomology
order: 17
---
## Statement

$H_1(B;\mathbb Q)$ is uncountable.

## Proof

The [compact](../compact.md) plane subspace $B$ is first countable and Hausdorff,
with [dimension at most one](../dim-at-most-one.md). It is path connected and locally
path connected as in the [small loop argument](../semilocally-simply-connected.md).

Thus the [countability criterion](../../../theorems/curve-countable-rational-homology.md)
would give semilocal simple connectivity. This [fails](../semilocally-simply-connected.md). $\blacksquare$
