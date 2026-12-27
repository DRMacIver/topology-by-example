---
name: 'Total countable compactness of a countable power'
kind: transfer
operator: countable-power
rule: iff-all
property: totally-countably-compact
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.power_iff
---
## Statement

The countable power $X^{\mathbb N}$ is
[totally countably compact](../properties/totally-countably-compact.md)
if and only if $X$ is.

## Proof

*From the base to the power.* Apply the
[countable product theorem](totally-countably-compact-countable-products.md).

*From the power to the base.* A coordinate projection is a
[continuous surjection](totally-countably-compact-continuous-images.md). $\blacksquare$
