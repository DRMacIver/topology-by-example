---
name: A countable power is H-closed iff its base is
kind: transfer
operator: countable-power
rule: iff-all
property: h-closed
status: lean
lean: TopologyByExample.HClosedSpace.power_iff
---
## Statement

The countable power $X^{\mathbb N}$ is [H-closed](../properties/h-closed.md) if and only if $X$ is H-closed.

## Proof

*From the base to the power.* Both [Hausdorffness](countable-power-t2.md)
and [quasi-H-closedness](countable-power-quasi-h-closed.md) pass to the countable power.

*From the power to the base.* Its [Hausdorffness](countable-power-t2.md) and
[quasi-H-closedness](countable-power-quasi-h-closed.md) pass back to the base. $\blacksquare$
