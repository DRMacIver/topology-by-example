---
name: 'Every finite power is hereditarily Hurewicz'
order: 2
status: lean
lean: TopologyByExample.BooleanSierpinski.example_subspace
---
## Statement

For each finite $m$, every subspace of $X^m$ is
[Hurewicz](../../../properties/hurewicz.md).

## Proof

For a given null set in $\mathbb R^m$, the
[choice of sequence](../index.md) gives a countable ordinal
$\beta$ such that all tuples of distinct points indexed from
$\beta$ onwards avoid that set. The earlier terms form a countable
exceptional set of coordinates, so the
[finite-power selection theorem](../../../theorems/measure-traces-hurewicz-powers.md)
applies. $\blacksquare$
