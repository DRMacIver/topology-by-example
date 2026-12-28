---
name: 'Uncountable rational first homology'
status: lean
lean: TopologyByExample.HawaiianEarring.uncountable_rat_firstHomology
order: 32
---
## Statement

$H_1(E;\mathbb Q)$ is uncountable.

## Proof

The earring is [compact](../compact.md), [metrizable](../metrizable.md) and
[path connected](../path-connected.md). It is locally path connected by
[local injective path connectedness](../locally-injectively-path-connected.md).
It has [dimension at most one](../dim-at-most-one.md).

Thus the [countability criterion](../../../theorems/curve-countable-rational-homology.md)
would give semilocal simple connectivity. This [fails](../semilocally-simply-connected.md). $\blacksquare$
