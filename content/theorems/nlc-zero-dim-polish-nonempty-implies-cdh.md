---
name: Nonempty nowhere locally compact zero-dimensional Polish spaces are countable dense homogeneous
kind: implication
hypotheses:
- completely-metrizable
- separable
- zero-dimensional
- nowhere-locally-compact
conditions:
- nonempty
conclusion: countable-dense-homogeneous
status: lean
lean: TopologyByExample.PolishSpaces.nowhereLocallyCompact_zeroDimensional_polish_countableDenseHomogeneous
---
## Statement

Every nonempty [completely metrizable](../properties/completely-metrizable.md), [separable](../properties/separable.md), [zero-dimensional](../properties/zero-dimensional.md), [nowhere locally compact](../properties/nowhere-locally-compact.md) space is [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

Every such space is homeomorphic to the Baire space $\mathbb{N}^{\mathbb{N}}$, on which any two countable dense subsets are matched by a back-and-forth construction of clopen cylinder partitions. $\blacksquare$
