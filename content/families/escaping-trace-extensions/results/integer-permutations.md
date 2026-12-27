---
name: 'Realizing every permutation of a sequence'
order: 38
when: [hausdorff]
status: lean
lean: TopologyByExample.EscapingTraces.Data.full
---
## Statement

For Hausdorff $X$ there are distinct integers $a_0,a_1,\ldots$
such that every permutation of these integers is realized by
a homeomorphism of $Y$.

## Proof

Take a [convergent sequence](subsequences.md) of distinct
integers. They are isolated and $Y$ is
[Hausdorff](../values/t2.md), so [every permutation extends](../../../theorems/isolated-sequence-permutations.md)
by the identity elsewhere. $\blacksquare$
