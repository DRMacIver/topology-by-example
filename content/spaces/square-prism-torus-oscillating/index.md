---
name: 'Prism over $Q\times D$ with an oscillating cylinder attached'
family: square-prisms
hypothesis: [product, no-klein, oscillating]
hypothesis_phrase: '$Y=Q\times D$ and one oscillating cylinder is attached'
order: 6
witness: {a: TopologyByExample.CWSquarePrisms.Factor.torus, o: 'false'}
witness_proofs:
  product: by decide
  no-klein: by decide
  oscillating: by decide
example: 'a prism over $Q\times D$ with an oscillating cylinder attached'
example_name: 'a prism over $Q\times D$ with an oscillating cylinder attached'
construction: base
forms:
  subject: 'a prism over $Q\times D$ with an oscillating cylinder attached'
---
## Definition

Form the [prism over the product of $Q$ and the degree-two torus attachment](../square-prism-torus/index.md).
Attach one [oscillating mapping cylinder](../oscillating-cylinder/index.md)
by identifying the left endpoint of its base with a vertex of the prism
and taking the quotient topology.

## Description

The space has [infinitely many homeomorphism orbits](../../families/square-prisms/values/not-orbits.md).
It retains [trivial first homology](../../families/square-prisms/values/first.md),
[torsion in second homology](../../families/square-prisms/values/not-homology.md)
and the [fixed-point property](../../families/square-prisms/values/fpp.md).
