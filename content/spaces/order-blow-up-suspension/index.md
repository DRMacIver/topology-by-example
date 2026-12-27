---
name: 'Blow-up around the suspension of the real projective plane'
family: order-complex-blow-ups
hypothesis: [suspension, finite, free, trivial, has-torsion]
hypothesis_phrase: '$P=D$'
order: 1
witness: {k: TopologyByExample.BlowUp.Examples.Model.suspension, r: '0'}
witness_proofs:
  suspension: by decide
  finite: by decide
  free: by decide
  trivial: by decide
  has-torsion: by decide
example: 'the blow-up around $|D|$ in the least multiple of four exceeding the number of vertices'
example_name: 'the blow-up around $|D|$'
construction: base
forms:
  subject: 'a blow-up around the suspension of the real projective plane'
---
## Definition

In the [family of blow-ups around order complexes](../../families/order-complex-blow-ups/index.md)
choose $P=D$. The dimension runs over all multiples of four
strictly greater than $\#P$.

## Description

The space is [simply connected](../../families/order-complex-blow-ups/values/simple.md)
and has [torsion in integral homology](../../families/order-complex-blow-ups/values/has-torsion.md).
Every continuous self-map [has a fixed point](../../families/order-complex-blow-ups/values/fixed.md).
