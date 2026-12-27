---
name: The ranked support ideal
family: ranked-support-products
hypothesis: [single, ideal]
hypothesis_phrase: '$J$ is a singleton and $k=1$'
witness:
  J: Unit
  k: 'fun _ : Unit ↦ true'
witness_proofs:
  ideal: 'fun _ ↦ rfl'
example: 'the ranked support ideal'
example_name: 'The ranked support ideal'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.RankedSupportStudy
forms:
  subject: 'the ranked support ideal'
---
## Definition

Use the [ranked supports](../../families/ranked-support-products/index.md)
admitted by the rule allowing finitely many bounds, with the
topology of pointwise convergence of their characteristic functions.

## Description

Symmetric difference and intersection make this a
[topological Boolean ring without identity](../../families/ranked-support-products/results/ideal.md).
The space is [Lindelöf](../../families/ranked-support-products/values/lindelof.md)
but [fails the D-property](../../families/ranked-support-products/values/van-douwen-d-space.md).
