---
name: 'Compact-boundedness of a countable power'
kind: transfer
operator: countable-power
rule: iff-all
property: compact-bounded
status: lean
lean: TopologyByExample.CompactBoundedSpace.power_iff
---
## Statement

The countable power $X^{\mathbb N}$ is [compact-bounded](../properties/compact-bounded.md)
if and only if $X$ is.

## Proof

*From the base to the power.* Use the [product theorem](compact-bounded-products.md).

*From the power to the base.* Each coordinate projection is a
[continuous surjection](compact-bounded-dense-images.md). $\blacksquare$
