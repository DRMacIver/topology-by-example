---
name: 'Blow-up around the product of the suspended projective plane and the icosahedral complex'
family: order-complex-blow-ups
hypothesis: [other, finite, torsion, trivial, has-torsion]
hypothesis_phrase: '$P=D\times I$'
order: 5
witness: {k: TopologyByExample.BlowUp.Examples.Model.suspendedIcosahedral, r: '0'}
witness_proofs:
  other: by decide
  finite: by decide
  torsion: by decide
  trivial: by decide
  has-torsion: by decide
example: 'the blow-up around $|D\times I|$ in the least multiple of four exceeding the number of vertices'
example_name: 'the blow-up around $|D\times I|$'
construction: base
forms:
  subject: 'a blow-up around the product of the suspended projective plane and the icosahedral complex'
---
## Definition

In the [family of blow-ups around order complexes](../../families/order-complex-blow-ups/index.md)
choose $P=D\times I$. The dimension runs over all multiples of four
strictly greater than $\#P$.

## Description

The [fundamental group is binary icosahedral](../../families/order-complex-blow-ups/values/finite.md).
The suspension gives [torsion in integral homology](../../families/order-complex-blow-ups/values/has-torsion.md)
while [first homology vanishes](../../families/order-complex-blow-ups/values/trivial.md).
