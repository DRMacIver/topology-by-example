---
name: Misra’s Urysohn subspace
aliases: []
cross_ids:
  pi-base: S000178
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.MisraSubspace
  module: TopologyByExample.Spaces.MisraProperties
references:
- source: misra-1972
  locator: Example 3.1, p. 352
---
## Definition

In [Misra’s $E_0$](../misra-e0/index.md), retain $a$, every row point $c_\alpha$, and every cell $a_{\alpha\beta}$, and give this set $M$ the subspace topology. Thus $b$ and all $b$-sheet cells are deleted. The retained set is closed, because its complement is open.

## Description

The space is [totally separated](totally-separated.md) but [not semiregular](semiregular.md). It is a [P-space](p-space.md), [scattered](scattered.md) and [metacompact](metacompact.md), but [not countably paracompact](countably-paracompact.md). Its [cardinality](results/cardinality.md) is $\aleph_1$.
