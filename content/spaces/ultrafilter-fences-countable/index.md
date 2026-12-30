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

This is the [space of fences with a common ultrafilter end](../../families/ultrafilter-fences/index.md)
whose set of arms is $\mathbb N$.

## Description

The space is [countably infinite](../../families/ultrafilter-fences/values/countably-infinite.md) and has
the [fixed-point property](../../families/ultrafilter-fences/values/fixed-point-property.md). It is
[strongly paracompact](../../families/ultrafilter-fences/values/strongly-paracompact.md), and
[every compact subset is finite](../../families/ultrafilter-fences/values/anticompact.md). The
[countable fan of fences](../countable-fence-fan/index.md) also joins
countably many alternating chains at one point, but it
[fails strong paracompactness](../countable-fence-fan/strongly-paracompact.md).
