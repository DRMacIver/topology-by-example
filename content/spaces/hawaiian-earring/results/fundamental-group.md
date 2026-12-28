---
name: 'Uncountable fundamental group'
status: lean
lean: TopologyByExample.HawaiianEarring.uncountable_fundamentalGroup
order: 30
---
## Statement

For each $x\in E$, $\pi_1(E,x)$ is uncountable.

## Proof

The earring is [compact](../compact.md), [metrizable](../metrizable.md) and
[path connected](../path-connected.md). It is locally path connected by
[local injective path connectedness](../locally-injectively-path-connected.md).
It has [dimension at most one](../dim-at-most-one.md).

Thus the [countability criterion](../../../theorems/curve-countable-fundamental-group.md)
would give semilocal simple connectivity. This [fails](../semilocally-simply-connected.md). $\blacksquare$
