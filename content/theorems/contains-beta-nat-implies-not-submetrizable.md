---
name: Spaces containing $\beta\mathbb{N}$ are not submetrizable
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~submetrizable
status: lean
lean: TopologyByExample.SizeTwoGapResolutions.not_submetrizableSpace_of_containsBetaNat
---
## Statement

No space that [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md) is [submetrizable](../properties/submetrizable.md).

## Proof

If $X$ admits a coarser metrizable topology, then an embedding of the compact space $\beta\mathbb{N}$ into $X$ remains a continuous injection into a Hausdorff metrizable space, hence a topological embedding. This would make $\beta\mathbb{N}$ metrizable and therefore sequentially compact, a contradiction. $\blacksquare$
