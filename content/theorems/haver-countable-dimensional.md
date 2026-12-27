---
name: Haver's property C for second countable countable-dimensional metric spaces
kind: general
concerns:
  properties: [metrizable, second-countable, countable-dimensional, ultraparacompact]
status: lean
lean: TopologyByExample.HasPropertyC.of_countableDimensional
---
## Statement

Every second countable [countable-dimensional](../properties/countable-dimensional.md)
metric space has [Haver's property $C$](haver-compatible-indices.md).

## Proof

Write the space as a countable union of zero-dimensional subspaces.
Each is second countable and hence Lindelöf. It is therefore
[ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md),
so even a single cover admits a disjoint open refinement covering the
subspace. Apply [countable additivity](haver-countable-unions.md).
$\blacksquare$
