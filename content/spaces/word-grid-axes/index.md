---
name: 'The two axes in the product of the word grids'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: 'TopologyByExample.Alpha.Transversal.Paths.Axes'
  module: TopologyByExample.Spaces.TransversalPaths
forms:
  subject: 'the two axes in the product of the word grids'
---
## Definition

In the [product of the two word grids](../word-grid-product/index.md)
$X\times Y$, let $o$ denote the origin in either grid. Give
$$
 Z=(X\times\{o\})\cup(\{o\}\times Y)
$$
the subspace topology.

## Description

The two axes meet at [the unique nonisolated point](almost-discrete.md).
Here the [full](full-transversal-dichotomy.md) and
[partial](partial-transversal-dichotomy.md) dichotomies both hold.
On the [square](../word-grid-axes-square/index.md) only the full one
survives.
