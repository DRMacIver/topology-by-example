---
name: 'Prism over the product of $Q$ and the degree-two torus attachment'
family: square-prisms
hypothesis: [product, no-klein, plain]
hypothesis_phrase: '$Y=Q\times D$ and the prism has no attachment'
order: 5
witness: {a: TopologyByExample.CWSquarePrisms.Factor.torus, o: 'true'}
witness_proofs:
  product: by decide
  no-klein: by decide
  plain: by decide
example: 'the prism over the product of $Q$ and the degree-two torus attachment'
example_name: 'the prism over $Q\times D$'
construction: base
forms:
  subject: 'the prism over the product of $Q$ and the degree-two torus attachment'
---
## Definition

Take $Y=Q\times D$ in the [family of prisms](../../families/square-prisms/index.md),
where $D$ is the [degree-two torus attachment](../../families/torsion-prisms/index.md).
Form $Y\times[0,1]$.

## Description

The [first homology vanishes](../../families/square-prisms/values/first.md)
and the [second homology contains a class of order two](../../families/square-prisms/values/not-homology.md).
This prism has [finitely many homeomorphism orbits](../../families/square-prisms/values/orbits.md)
and the [fixed-point property](../../families/square-prisms/values/fpp.md).
