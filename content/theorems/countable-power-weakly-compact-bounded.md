---
name: 'Weak compact-boundedness of a countable power'
kind: transfer
operator: countable-power
rule: iff-all
property: weakly-compact-bounded
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.power_iff
---
## Statement

The countable power $X^{\mathbb N}$ is [weakly compact-bounded](../properties/weakly-compact-bounded.md)
if and only if $X$ is.

## Proof

*From the base to the power.* Use the [product theorem](weakly-compact-bounded-products.md).

*From the power to the base.* Each coordinate projection is a
[continuous surjection](weakly-compact-bounded-dense-images.md). $\blacksquare$
