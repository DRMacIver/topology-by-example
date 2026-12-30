---
name: 'Ultrafilter fences with $2^{\mathfrak c}$ arms'
family: ultrafilter-fences
construction: base
hypothesis: [uncountable, power]
hypothesis_phrase: '$|I|=2^{\mathfrak c}$'
order: 3
witness: {I: 'Set ℝ'}
witness_proofs: {uncountable: TopologyByExample.FenceArms.set_real_uncountable, power: TopologyByExample.FenceArms.set_real_size}
example: 'one fence for each element of $\mathcal P(\mathbb R)$'
example_name: 'the ultrafilter fences with $2^{\mathfrak c}$ arms'
lean:
  module: TopologyByExample.Theorems.FenceArms.Rows
forms:
  subject: 'the ultrafilter fences with $2^{\mathfrak c}$ arms'
---
## Definition

This is the [space of fences with a common ultrafilter end](../../families/ultrafilter-fences/index.md)
whose set of arms is $\mathcal P(\mathbb R)$.

## Description

The space has [cardinality $2^{\mathfrak c}$](../../families/ultrafilter-fences/values/cardinality-2-to-c.md).
It is [strongly paracompact](../../families/ultrafilter-fences/values/strongly-paracompact.md) and has the
[fixed-point property](../../families/ultrafilter-fences/values/fixed-point-property.md), but it
[fails countable tightness](../../families/ultrafilter-fences/values/countable-tightness.md).
