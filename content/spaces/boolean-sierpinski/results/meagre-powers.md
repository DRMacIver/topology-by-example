---
name: 'Every power with at least two coordinates is meagre'
order: 4
status: lean
lean: TopologyByExample.BooleanSierpinski.example_meagre_power
---
## Statement

For $|I|\geq 2$ the power $X^I$ is meagre in itself.
In particular $X^2$ is not [Baire](../../../properties/baire.md).

## Proof

The [choice of the sequence](../index.md) gives null tuple avoidance
in every finite power. The
[meagreness theorem](../../../theorems/measure-traces-meagre-powers.md)
applies. Since the square is nonempty, being meagre in itself
excludes the Baire property. $\blacksquare$
