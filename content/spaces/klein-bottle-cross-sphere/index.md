---
name: Product of the Klein bottle and the two-sphere
construction:
  operator: product
  args: [klein-bottle, sphere]
lean:
  type: "TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2"
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the product of the Klein bottle and the two-sphere
---
## Definition

Take the product of the [Klein bottle](../klein-bottle/index.md)
and the [two-sphere](../sphere/index.md).

## Description

The first projection has a section, so the
[nonzero element of order two](torsion-free-homology.md) in the first
homology of the Klein bottle survives in the product.
Its [Euler characteristic](euler-characteristic-zero.md) vanishes.
