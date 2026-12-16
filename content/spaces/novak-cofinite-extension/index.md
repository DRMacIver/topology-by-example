---
name: Cofinite extension of Novák's space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.Spaces.NovakCofiniteExtension.Space
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle05
forms:
  subject: the cofinite extension of Novák's space
---
## Definition

The disjoint union of [Novák's space](../novak-space/index.md) with an uncountable set $A$ of cardinality $\mathfrak{c}$, in which a subset $U$ is open when $U \cap X$ is open in Novák's space and, whenever $U$ is nonempty, $A \setminus U$ is finite.

## Description

The extension is $T_1$ and countably compact (hence countably metacompact). However, its [square](../novak-cofinite-extension-square/index.md) contains the non-countably-compact square of Novák's space as a closed subspace while every nonempty open set has cofinite trace on the added diagonal, which forces countable metacompactness to fail.
