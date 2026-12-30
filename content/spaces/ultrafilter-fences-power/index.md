---
name: 'Ultrafilter fences with $2^{\mathfrak c}$ arms'
family: ultrafilter-fences
construction: base
hypothesis: [uncountable, power]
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

Use [fences with a common ultrafilter end](../../families/ultrafilter-fences/index.md),
taking the set of arms to be $\mathcal P(\mathbb R)$.

## Description

This member has the cardinality of the [fan of fences](../fence-fan/index.md). The ultrafilter neighbourhood condition allows a star-finite refinement for every open cover.
