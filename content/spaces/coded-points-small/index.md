---
name: 'Space of coded points for a set of cardinality at most $\mathfrak c$'
family: coded-points
hypothesis: [small]
order: 1
witness: {M: 'ℝ'}
witness_proofs:
  small: 'Cardinal.mk_real.le'
example: '$\mathbb R$'
example_name: 'the space of coded points for the set $\mathbb R$'
construction: base
lean:
  module: TopologyByExample.Spaces.CodedPoints
forms:
  subject: 'the space of coded points for a set of cardinality at most $\mathfrak c$'
---
## Definition

Take the [space of coded points](../../families/coded-points/index.md) for a set $M$ of cardinality at most $\mathfrak c$ with more than one element, for example for $M=\mathbb R$.

## Description

The space has [cardinality $\mathfrak c$](../../families/coded-points/values/cardinality-c.md). It is [completely regular](../../families/coded-points/values/completely-regular.md), [connected](../../families/coded-points/values/connected.md) and [locally connected](../../families/coded-points/values/locally-connected.md), but it has [no countable dispersion set](../../families/coded-points/values/has-countable-dispersion-set.md). It satisfies the [countable chain condition](../../families/coded-points/values/countable-chain-condition.md), and it is [anticompact](../../families/coded-points/values/anticompact.md). It is neither [separable](../../families/coded-points/values/separable.md) nor [countably tight](../../families/coded-points/values/countable-tightness.md), and it is neither [metacompact](../../families/coded-points/values/metacompact.md) nor [countably paracompact](../../families/coded-points/values/countably-paracompact.md). It is [pseudocompact](../../families/coded-points/values/pseudocompact.md) but [not countably metacompact](../../families/coded-points/values/countably-metacompact.md).
