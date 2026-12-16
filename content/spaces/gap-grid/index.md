---
name: Gap grid
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.Spaces.GapGrid.X
  module: TopologyByExample.Spaces.General.Bundle28
forms:
  subject: the gap grid
---
## Definition

Give $\mathbb Z^2$ the upper-set topology for the partial order
$$
(i,j)\le(k,l)\quad\Longleftrightarrow\quad
i\le k\ \text{ and }\ (j=l\ \text{ or }\ j+2\le l).
$$

## Description

The gap in the vertical order gives each point two vertical covers and
one horizontal cover. Comparing paths of different lengths through these
covers forces every [homeomorphism](uniquely-homogeneous.md) to be a
translation. The [cofinite refinement](../cofinite-refinement-gap-grid/index.md)
retains the same homeomorphisms.
