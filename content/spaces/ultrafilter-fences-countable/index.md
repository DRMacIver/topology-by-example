---
name: 'Ultrafilter fences with countably many arms'
family: ultrafilter-fences
construction: base
hypothesis: [omega]
order: 1
witness: {I: 'ℕ'}
witness_proofs: {omega: Cardinal.mk_nat}
example: 'one fence for each element of $\mathbb N$'
example_name: 'the ultrafilter fences with countably many arms'
lean:
  module: TopologyByExample.Theorems.FenceArms.Rows
forms:
  subject: 'the ultrafilter fences with countably many arms'
---
## Definition

Use [fences with a common ultrafilter end](../../families/ultrafilter-fences/index.md),
taking the set of arms to be $\mathbb N$.

## Description

The whole space is countable. As for the [countable fan of fences](../countable-fence-fan/index.md), there are countably many alternating chains. The neighbourhoods of the common point give this example both strong paracompactness and anticompactness.
