---
name: The countable power of the space of ranked supports
family: ranked-support-products
hypothesis: [infinite, original]
hypothesis_phrase: '$J=\mathbb N$ and $k=0$'
witness:
  J: 'ℕ'
  k: 'fun _ : ℕ ↦ false'
witness_proofs:
  original: 'fun _ ↦ rfl'
example: 'the countable power of the space of ranked supports'
example_name: 'The countable power of the space of ranked supports'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.RankedSupportStudy
forms:
  subject: 'the countable power of the space of ranked supports'
---
## Definition

Take the product of countably infinitely many copies of
[the space of ranked supports](../ranked-supports/index.md),
using the single bound in the admission rule.

## Description

The product is [ultraparacompact](../../families/ranked-support-products/values/ultraparacompact.md)
and [proximal](../../families/ranked-support-products/values/proximal.md).
A closed copy of one factor prevents it from being a
[D-space](../../families/ranked-support-products/values/van-douwen-d-space.md).
