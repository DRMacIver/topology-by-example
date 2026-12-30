---
name: 'Ultrafilter fences with $\mathfrak c$ arms'
family: ultrafilter-fences
construction: base
hypothesis: [uncountable, continuum]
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

Use [fences with a common ultrafilter end](../../families/ultrafilter-fences/index.md),
taking the set of arms to be $\mathbb R$.

## Description

At this size the fixed-point property holds even though all compact sets are finite and the tightness is uncountable.
