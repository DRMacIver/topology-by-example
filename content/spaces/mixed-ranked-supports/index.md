---
name: The product of the two ranked support spaces
family: ranked-support-products
hypothesis: [both]
hypothesis_phrase: '$J=\{0,1\}$ and $k$ is the identity'
witness:
  J: Bool
  k: '(id : Bool → Bool)'
witness_proofs:
  both: 'Function.bijective_id'
example: 'the product of the two ranked support spaces'
example_name: 'The product of the two ranked support spaces'
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.RankedSupportStudy
forms:
  subject: 'the product of the two ranked support spaces'
---
## Definition

Take the product of [the original space](../ranked-supports/index.md)
and [the ideal](../ranked-ideal/index.md), one factor for each
admission rule.

## Description

The proof of [Lindelöfness](../../families/ranked-support-products/values/lindelof.md)
allows different rank bounds in the two factors. Their product
has a [rational factor](../../families/ranked-support-products/results/rationals.md)
and is [meagre in itself](../../families/ranked-support-products/values/second-category.md).
