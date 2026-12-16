---
name: Product of the cylinder on the theta graph and the real projective plane
construction:
  operator: product
  args: [theta-cylinder, real-projective-plane]
lean:
  type: "(TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane"
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the product of the cylinder on the theta graph and the real projective plane
---
## Definition

Take the product of the [cylinder on the theta graph](../theta-cylinder/index.md)
and the [real projective plane](../real-projective-plane/index.md).

## Description

The first projection has a section, so the product retains the
[nontrivial first homology](trivial-first-homology.md) of the
cylinder on the theta graph. The integral homology of the product
[contains torsion](torsion-free-homology.md).
The product is [not homogeneous](homogeneous.md).
