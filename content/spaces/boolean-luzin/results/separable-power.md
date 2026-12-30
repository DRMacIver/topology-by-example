---
name: 'Every subspace of the countable power is separable'
order: 4
status: lean
lean: TopologyByExample.BooleanLuzin.example_countablePower_separable
---
## Statement

The countable power of the [clopen refinement](../index.md) is
[hereditarily separable](../../../properties/hereditarily-separable.md).

## Proof

The coordinate injection satisfies the neighbourhood condition
verified in the [finite-power argument](finite-powers.md). Thus all
finite powers are [hereditarily separable](../../../theorems/generic-image-separable-powers.md).
The result follows by [lifting countable dense sets from the finite powers](../../../theorems/hereditarily-separable-countable-powers.md). $\blacksquare$
