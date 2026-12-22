---
name: Dispersion point of an Erdős fan
kind: transfer
operator: erdos-fan
conditions: [arg1.nonempty]
clauses: [[~arg1.metrizable, ~arg1.totally-disconnected, result.has-dispersion-point]]
status: lean
lean: TopologyByExample.ErdosFan.hasDispersionPoint
---
## Statement

If $X$ is nonempty, [metrizable](../properties/metrizable.md) and
[totally disconnected](../properties/totally-disconnected.md), the tip of
the [Erdős fan](../operators/erdos-fan.md) $F_E(X)$ is a
[dispersion point](../properties/has-dispersion-point.md).

## Proof

The fan is [connected](erdos-fan-connected.md). Removing its tip leaves a
space [homeomorphic](erdos-fan-metrizable.md) to $(E\setminus\{p\})\times X$.
Both [the first factor](../spaces/complete-erdos-dispersion-space/has-dispersion-point.md)
and $X$ are totally disconnected. A connected subset projects to at most
one point in each factor, so it has at most one point. $\blacksquare$
