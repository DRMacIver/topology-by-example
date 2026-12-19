---
name: 'Prism over the complex $Q$ with homotopic axes'
family: square-prisms
hypothesis: [core, no-klein, plain]
hypothesis_phrase: '$Y=Q$ and the prism has no attachment'
order: 1
witness: {a: TopologyByExample.CWSquarePrisms.Factor.plain, o: 'true'}
witness_proofs:
  core: by decide
  no-klein: by decide
  plain: by decide
example: 'the prism over the complex $Q$ with homotopic axes'
example_name: 'the prism over $Q$'
construction: base
forms:
  subject: 'the prism over the complex $Q$ with homotopic axes'
---
## Definition

Take the complex $Q$ from the [construction joining the two axes of a product](../../families/square-prisms/index.md).
Form $Q\times[0,1]$.

## Description

This [aspherical](../../families/square-prisms/values/asph.md)
prism has [torsion-free integral homology](../../families/square-prisms/values/homology.md)
and [finitely many homeomorphism orbits](../../families/square-prisms/values/orbits.md).
Its [nonzero cup square forces a fixed point](../../families/square-prisms/values/fpp.md)
for every continuous self-map.
