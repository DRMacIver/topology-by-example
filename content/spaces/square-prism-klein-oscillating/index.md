---
name: 'Prism over $Q\times K$ with an oscillating cylinder attached'
family: square-prisms
hypothesis: [product, klein, oscillating]
hypothesis_phrase: '$Y=Q\times K$ and one oscillating cylinder is attached'
order: 4
witness: {a: TopologyByExample.CWSquarePrisms.Factor.klein, o: 'false'}
witness_proofs:
  product: by decide
  klein: by decide
  oscillating: by decide
example: 'a prism over $Q\times K$ with an oscillating cylinder attached'
example_name: 'a prism over $Q\times K$ with an oscillating cylinder attached'
construction: base
forms:
  subject: 'a prism over $Q\times K$ with an oscillating cylinder attached'
---
## Definition

Form the [prism over the product of $Q$ and the Klein bottle attachment](../square-prism-klein/index.md).
Attach one [oscillating mapping cylinder](../oscillating-cylinder/index.md)
by identifying the left endpoint of its base with a vertex of the prism
and taking the quotient topology.

## Description

The [class of order two in first homology](../../families/square-prisms/values/not-first.md)
survives the attachment. The resulting space has
[infinitely many homeomorphism orbits](../../families/square-prisms/values/not-orbits.md)
and the [fixed-point property](../../families/square-prisms/values/fpp.md).
