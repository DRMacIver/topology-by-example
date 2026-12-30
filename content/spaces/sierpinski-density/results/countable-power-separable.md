---
name: 'The countable power is hereditarily separable'
order: 5
status: lean
lean: TopologyByExample.DensityPowers.countablePower_separable
---
## Statement

Every subspace of $X^{\mathbb N}$ is separable.

## Proof

The [choice of sequence](null-avoidance.md) and
[thickness of neighbourhoods](thick-neighbourhoods.md) give
[hereditary separability in every finite power](../../../theorems/thick-neighbourhoods-separable.md).
This passes to the
[countable power](../../../theorems/hereditarily-separable-countable-powers.md).

The [measure refinement of a Sierpiński set](../../boolean-sierpinski/index.md)
also has hereditarily Hurewicz finite powers, but there
[even the original space is nonseparable](../../boolean-sierpinski/separable.md). $\blacksquare$
