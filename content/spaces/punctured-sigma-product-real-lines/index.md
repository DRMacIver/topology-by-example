---
name: Punctured Σ-product of continuum many real lines
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MarkedSupports.Space
  module: TopologyByExample.Spaces.General.Bundle29
forms:
  subject: the punctured Σ-product of continuum many real lines
---
## Definition

Remove the zero vector from the
[Σ-product of continuum many real lines](../sigma-product-real-lines/index.md).
Thus the space consists of functions $x:\mathbb R\to\mathbb R$ with
nonempty countable support, in the topology of pointwise convergence.

## Description

This subspace of a [topological $W$-group](embeds-in-w-group.md)
[fails countable metacompactness](countably-metacompact.md).
The obstruction comes from the closed sets of vectors vanishing
on longer and longer left rays.
