---
name: Connectedness of an Erdős fan
kind: transfer
operator: erdos-fan
conditions: [arg1.nonempty]
clauses: [[result.connected]]
status: lean
lean: TopologyByExample.ErdosFan.preconnectedSpace
---
## Statement

The [Erdős fan](../operators/erdos-fan.md) over any nonempty space is
[connected](../properties/connected.md).

## Proof

Each branch is a [continuous image](erdos-fan-metrizable.md) of the
[connected space $E$](../spaces/complete-erdos-dispersion-space/has-dispersion-point.md).
The branches cover the fan and all contain the tip. $\blacksquare$
