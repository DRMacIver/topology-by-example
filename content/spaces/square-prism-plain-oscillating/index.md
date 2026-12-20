---
name: 'Prism over $Q$ with an oscillating cylinder attached'
family: square-prisms
hypothesis: [core, no-klein, oscillating]
hypothesis_phrase: '$Y=Q$ and one oscillating cylinder is attached'
order: 2
witness: {a: TopologyByExample.CWSquarePrisms.Factor.plain, o: 'false'}
witness_proofs:
  core: by decide
  no-klein: by decide
  oscillating: by decide
example: 'a prism over $Q$ with an oscillating cylinder attached'
example_name: 'a prism over $Q$ with an oscillating cylinder attached'
construction: base
forms:
  subject: 'a prism over $Q$ with an oscillating cylinder attached'
---
## Definition

Form the [prism over $Q$](../square-prism-plain/index.md). Attach one
[oscillating mapping cylinder](../oscillating-cylinder/index.md) by
identifying the left endpoint of its base with a vertex of the prism
and taking the quotient topology.

## Description

The attachment gives [infinitely many homeomorphism orbits](../../families/square-prisms/values/not-orbits.md).
The space still has [torsion-free homology](../../families/square-prisms/values/homology.md)
and the [fixed-point property](../../families/square-prisms/values/fpp.md).
