---
name: 'Ultrafilter fences with $\mathfrak c$ arms'
family: ultrafilter-fences
construction: base
hypothesis: [uncountable, continuum]
hypothesis_phrase: '$|I|=\mathfrak c$'
order: 2
witness: {I: 'ℝ'}
witness_proofs: {continuum: Cardinal.mk_real}
example: 'one fence for each element of $\mathbb R$'
example_name: 'the ultrafilter fences with $\mathfrak c$ arms'
lean:
  module: TopologyByExample.Theorems.FenceArms.Rows
forms:
  subject: 'the ultrafilter fences with $\mathfrak c$ arms'
---
## Definition

This is the [space of fences with a common ultrafilter end](../../families/ultrafilter-fences/index.md)
whose set of arms is $\mathbb R$.

## Description

The space has [cardinality $\mathfrak c$](../../families/ultrafilter-fences/values/cardinality-c.md). It has
the [fixed-point property](../../families/ultrafilter-fences/values/fixed-point-property.md), although
[every compact subset is finite](../../families/ultrafilter-fences/values/anticompact.md) and it
[fails countable tightness](../../families/ultrafilter-fences/values/countable-tightness.md).
