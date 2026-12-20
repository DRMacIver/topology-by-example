---
name: Embedding proximal spaces in topological $W$-groups
origin: here
status: solved-here
settled_by: The proximal branch space is a counterexample.
lean:
  - declaration: TopologyByExample.ProximalTree.proximal
    statement: The proximal branch space is proximal.
  - declaration: TopologyByExample.ProximalTree.not_embeds
    statement: The proximal branch space embeds in no topological $W$-group.
literature_search: 'Searches for topological W-groups, proximal embeddings and normal subspaces of Σ-products found characterisations for compact Hausdorff spaces via Corson compactness but no answer to the general question.'
properties: [proximal, embeds-in-w-group]
combinations: [[proximal, ~embeds-in-w-group]]
references:
  - {source: clontz-gruenhage-2014, locator: "Abstract, p. 1"}
  - {source: tkachuk-2024, locator: "Abstract"}
---
## Statement

Does every [proximal space](../properties/proximal.md)
[embed in a topological $W$-group](../properties/embeds-in-w-group.md)?

## Solution

No. In the [proximal branch space](../spaces/proximal-branch-space/index.md)
two distinct branches share only countably many nodes. The entourage player
can [monitor these nodes](../spaces/proximal-branch-space/proximal.md)
over the course of a play. In a proposed ambient group a single branch
provides enough pairs of points to
[defeat any neighbourhood strategy](../spaces/proximal-branch-space/embeds-in-w-group.md)
at the identity.

## Discussion

Every proximal space is a [$W$-space](../theorems/proximal-implies-w-space.md).
The [embedding of a Corson compact space](../theorems/corson-compact-implies-embeds-in-w-group.md)
uses a Σ-product of real lines.

A separable Hausdorff proximal space is
[second countable](../theorems/proximal-separable-implies-second-countable.md)
and [completely regular](../theorems/proximal-implies-completely-regular.md),
hence [metrizable](../theorems/regular-t2-second-countable-implies-metrizable.md)
and [embeddable](../theorems/pseudometrizable-implies-embeds-in-w-group.md).
