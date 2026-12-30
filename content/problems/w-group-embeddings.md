---
name: Embedding Dowker spaces in topological $W$-groups
origin: here
status: open
literature_search: 'Searches for topological W-groups, normal subspaces of Σ-products and Dowker spaces found characterisations for compact Hausdorff spaces via Corson compactness but no answer for Dowker spaces.'
properties: [dowker, embeds-in-w-group]
combinations: [[dowker, embeds-in-w-group]]
references:
  - {source: clontz-gruenhage-2014, locator: "Abstract, p. 1"}
  - {source: tkachuk-2024, locator: "Abstract"}
---
## Statement

Can a [Dowker space](../properties/dowker.md)
[embed in a topological $W$-group](../properties/embeds-in-w-group.md)?

## Discussion

A separable subspace of a topological $W$-group is
[pseudometrizable](../theorems/embeds-in-w-group-separable-implies-pseudometrizable.md),
hence [paracompact](../theorems/pseudometrizable-implies-paracompact.md)
and therefore [countably paracompact](../theorems/paracompact-implies-countably-paracompact.md).
Thus any Dowker example must be nonseparable.
Under [club guessing with cofinal intersections](../axioms/club-guessing-star.md),
[Good’s ordinal Dowker space](../spaces/good-ordinal-dowker-space/index.md)
[does not embed](../spaces/good-ordinal-dowker-space/embeds-in-w-group.md).

The [punctured Σ-product of continuum many real lines](../spaces/punctured-sigma-product-real-lines/index.md)
[embeds](../spaces/punctured-sigma-product-real-lines/embeds-in-w-group.md)
and [fails countable metacompactness](../spaces/punctured-sigma-product-real-lines/countably-metacompact.md).
This [rules out countable paracompactness](../theorems/countably-paracompact-implies-countably-metacompact.md).
However, the space [fails normality](../spaces/punctured-sigma-product-real-lines/normal.md).

The [corresponding question about proximal spaces](w-group-proximal.md)
has a negative answer.
