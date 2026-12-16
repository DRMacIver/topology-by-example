---
name: Square of the cofinite extension of Novák's space
construction:
  operator: product
  args: [novak-cofinite-extension, novak-cofinite-extension]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space"
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle05
forms:
  subject: the square of the cofinite extension of Novák's space
---
## Definition

The [product](../../operators/product.md) of the [cofinite extension of Novák's space](../novak-cofinite-extension/index.md) with itself.

## Description

Although the factor is $T_1$ and countably compact (hence countably metacompact), its square is not countably metacompact: any decreasing sequence of closed sets with empty intersection admitting open supersets with empty intersection would cover the uncountable added diagonal by countably many finite complements, forcing the square to be countably compact, which contradicts the presence of the non-countably-compact square of Novák's space as a closed subspace.
