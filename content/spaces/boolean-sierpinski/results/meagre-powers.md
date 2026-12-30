---
name: 'Every power with at least two coordinates is meagre'
order: 4
status: lean
lean: TopologyByExample.BooleanSierpinski.example_meagre_power
---
## Statement

For $|I|\geq 2$ the power $X^I$ is meagre in itself.

## Proof

The [choice of the sequence](../index.md) gives null tuple avoidance
in every finite power. The
[meagreness theorem](../../../theorems/measure-traces-meagre-powers.md)
applies. $\blacksquare$

Since $X$ is nonempty, none of these powers is
[Baire](../../../properties/baire.md).
