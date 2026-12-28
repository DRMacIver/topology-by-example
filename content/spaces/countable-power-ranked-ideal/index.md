---
name: The countable power of the ranked support ideal
family: ranked-support-products
hypothesis: [infinite, ideal]
hypothesis_phrase: '$J=\mathbb N$ and $k=1$'
witness:
  J: 'ℕ'
  k: 'fun _ : ℕ ↦ true'
witness_proofs:
  ideal: 'fun _ ↦ rfl'
example: 'the countable power of the ranked support ideal'
example_name: 'The countable power of the ranked support ideal'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.RankedSupportStudy
forms:
  subject: 'the countable power of the ranked support ideal'
---
## Definition

Take the product of countably infinitely many copies of
[the ranked support ideal](../ranked-ideal/index.md).

## Description

This is a [topological group](../../families/ranked-support-products/values/admits-topological-group-structure.md)
whose countable powers are
[Lindelöf](../../families/ranked-support-products/values/lindelof.md)
by regrouping the coordinates. Its neighbourhood assignments admit
[closed second countable kernels](../../families/ranked-support-products/results/kernels.md).
