---
name: 'Every finite power is hereditarily Hurewicz'
order: 3
status: lean
lean: TopologyByExample.DensityPowers.example_subspace
---
## Statement

For each finite $m$, every subspace of $S^m$ is
[Hurewicz](../../../properties/hurewicz.md).

## Proof

The [choice of the sequence](null-avoidance.md) ensures that for
each Lebesgue null subset of $\mathbb R^m$ some countable initial
segment can be discarded to make every tuple of distinct remaining
terms avoid it. Together with the
[neighbourhood calculation](thick-neighbourhoods.md), this gives
the hypotheses of the
[selection theorem](../../../theorems/thick-neighbourhoods-hurewicz.md). $\blacksquare$
