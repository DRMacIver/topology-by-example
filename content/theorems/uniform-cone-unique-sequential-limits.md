---
name: Unique sequential limits on uniform-height cones
kind: transfer
operator: uniform-cone
rule: all-implies
property: unique-sequential-limits
status: lean
lean: TopologyByExample.UniformConeSequentialLimits.uniqueSequentialLimitsSpace_uniformCone
---
## Statement

If $X$ has [unique sequential limits](../properties/unique-sequential-limits.md),
so does the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$.

## Proof

Two limits of the same sequence have the same height by continuity.
At height zero both must be the apex. At positive height the sequence
is eventually in the open product $X\times(0,1]$. Each coordinate of
its tail has a unique limit, so the two points agree. $\blacksquare$
