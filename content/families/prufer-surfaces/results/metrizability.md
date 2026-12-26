---
name: 'Metrizability and the size of the set of centres'
order: 9
status: lean
lean: TopologyByExample.Pruefer.metrizableSpace_iff
---
## Statement

The surface $P_A$ is metrizable if and only if $A$ is countable.

## Proof

*If $A$ is countable.* Use the
[metrization theorem for a countable base](../values/metrizable.md).

*If the surface is metrizable.* It is normal, so
[the crossing argument for normality](normality.md) makes $A$ countable. $\blacksquare$
