---
name: 'The countable power is hereditarily separable'
order: 5
status: lean
lean: TopologyByExample.DensityPowers.countablePower_separable
---
## Statement

Every subspace of $S^{\mathbb N}$ is [separable](../../../properties/separable.md).

## Proof

The [choice of sequence](null-avoidance.md) and
[thickness of neighbourhoods](thick-neighbourhoods.md) give
[hereditary separability in every finite power](../../../theorems/thick-neighbourhoods-separable.md).
This passes to the
[countable power](../../../theorems/hereditarily-separable-countable-powers.md). $\blacksquare$

The [measure refinement of a Sierpiński set](../../boolean-sierpinski/index.md)
also has [hereditarily Hurewicz finite powers](../../boolean-sierpinski/results/finite-powers.md), but there
[even the original space is nonseparable](../../boolean-sierpinski/separable.md).
