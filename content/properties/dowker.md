---
name: Dowker space
aliases: []
role: secondary
cross_ids:
  pi-base: P000127
lean: TopologyByExample.DowkerSpace (X)
lean_invariant: TopologyByExample.DowkerSpace.invariant
forms:
  adjective: a Dowker space
  predicate: is a Dowker space
  negation: is not a Dowker space
  plural: are Dowker spaces
  plural_negation: are not Dowker spaces
---
## Definition

A **Dowker space** is a [normal Hausdorff](normal-hausdorff.md) space that is not [countably paracompact](countably-paracompact.md).

## Motivation

A normal Hausdorff space $X$ has a normal product with the unit interval [if and only if it is countably paracompact](../theorems/dowker-product-characterization.md). A Dowker space is thus a normal Hausdorff space whose product with $[0,1]$ is not normal. Such spaces lie outside the usual classes with good covering properties: no Dowker space is [paracompact](paracompact.md) or [countably compact](countably-compact.md). [Balogh's space](../spaces/balogh-dowker/index.md) is an example.
