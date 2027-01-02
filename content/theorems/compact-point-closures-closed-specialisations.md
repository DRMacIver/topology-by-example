---
name: 'Closed specialisations in $T_0$ spaces with compact point closures'
kind: general
concerns:
  properties: [compact-point-closures, t0, has-closed-point]
status: lean
lean: TopologyByExample.CompactPointClosures.closed
---
## Statement

In a [$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md),
every point specialises to a [closed point](../properties/has-closed-point.md).

## Proof

The closure of $\{x\}$ is a nonempty compact $T_0$ space. It therefore
[has a closed point](compact-t0-nonempty-implies-has-closed-point.md).
This point is closed in the whole space since the subspace is closed. $\blacksquare$
