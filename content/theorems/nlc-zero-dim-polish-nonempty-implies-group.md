---
name: Nonempty nowhere locally compact zero-dimensional Polish spaces admit a group structure
kind: implication
hypotheses:
- completely-metrizable
- separable
- zero-dimensional
- nowhere-locally-compact
conditions:
- nonempty
conclusion: admits-topological-group-structure
status: lean
lean: TopologyByExample.PolishSpaces.nowhereLocallyCompact_zeroDimensional_polish_admitsTopologicalGroupStructure
---
## Statement

Every nonempty [completely metrizable](../properties/completely-metrizable.md), [separable](../properties/separable.md), [zero-dimensional](../properties/zero-dimensional.md), [nowhere locally compact](../properties/nowhere-locally-compact.md) space [admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

Every such space is homeomorphic to the Baire space $\mathbb{N}^{\mathbb{N}}$, which is homeomorphic to the topological group $\mathbb{Z}^{\mathbb{N}}$. $\blacksquare$
