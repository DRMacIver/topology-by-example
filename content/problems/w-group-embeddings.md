---
name: Embedding proximal and Dowker spaces in topological $W$-groups
origin: here
status: open
literature_search: 'Searches for topological W-groups, proximal embeddings, normal subspaces of Σ-products and Dowker spaces found characterisations for compact Hausdorff spaces via Corson compactness but no answer to either general question.'
properties: [proximal, embeds-in-w-group, dowker]
combinations:
  - [proximal, ~embeds-in-w-group]
  - [dowker, embeds-in-w-group]
references:
  - {source: clontz-gruenhage-2014, locator: "Abstract, p. 1"}
  - {source: tkachuk-2024, locator: "Abstract"}
---
## Statement

Does every [proximal space](../properties/proximal.md)
[embed in a topological $W$-group](../properties/embeds-in-w-group.md)?
Can a [Dowker space](../properties/dowker.md) admit such an embedding?

## Discussion

Every proximal space is a [$W$-space](../theorems/proximal-implies-w-space.md).
The first question asks for an ambient topological group that retains
this property. For compact Hausdorff spaces the cited characterisations
identify both proximality and embeddability with
[Corson compactness](../properties/corson-compact.md). The embedding
of a [Corson compact space](../theorems/corson-compact-implies-embeds-in-w-group.md)
uses a Σ-product of real lines.

A separable Hausdorff proximal space is
[second countable](../theorems/proximal-separable-implies-second-countable.md)
and [completely regular](../theorems/proximal-implies-completely-regular.md),
hence [metrizable](../theorems/regular-t2-second-countable-implies-metrizable.md)
and [embeddable](../theorems/pseudometrizable-implies-embeds-in-w-group.md).
In the other direction, a separable subspace of a topological $W$-group is
[pseudometrizable](../theorems/embeds-in-w-group-separable-implies-pseudometrizable.md),
hence [paracompact](../theorems/pseudometrizable-implies-paracompact.md)
and therefore [countably paracompact](../theorems/paracompact-implies-countably-paracompact.md).
Thus any Dowker example must be nonseparable.

The [punctured Σ-product of continuum many real lines](../spaces/punctured-sigma-product-real-lines/index.md)
[embeds](../spaces/punctured-sigma-product-real-lines/embeds-in-w-group.md)
and [fails countable metacompactness](../spaces/punctured-sigma-product-real-lines/countably-metacompact.md).
This [rules out countable paracompactness](../theorems/countably-paracompact-implies-countably-metacompact.md).
However, the space [fails normality](../spaces/punctured-sigma-product-real-lines/normal.md).
