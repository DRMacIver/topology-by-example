---
name: Countable sum of the antipodal quotients of sign triples
construction:
  operator: product
  args: [discrete-naturals, antipodal-sign-triples]
lean:
  type: "ℕ × TopologyByExample.SignTriples.Space"
  module: TopologyByExample.Theorems.AlgebraicTopology.Bundle04
forms:
  subject: the countable sum of antipodal sign spaces
---
## Definition

Take the [product](../../operators/product.md) of the
[discrete natural numbers](../discrete-naturals/index.md) with the
[antipodal quotient of the nonzero sign triples](../antipodal-sign-triples/index.md).
Each natural number indexes an open and closed copy of the quotient.

## Description

The space is countably infinite since the second factor is
[finite](../antipodal-sign-triples/finite.md) and nonempty.
[Asphericity passes to factors](../../theorems/product-aspherical.md)
of nonempty products, so the [nontrivial higher homotopy](../antipodal-sign-triples/aspherical.md)
of the second factor rules out asphericity of the product.
Similarly, the [torsion in its integral homology](../antipodal-sign-triples/torsion-free-homology.md)
[remains in the product](../../theorems/product-torsion-free-homology-reflects.md).
