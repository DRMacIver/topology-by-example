---
name: 'Pointwise functions on a Prüfer surface with a compact set of $\mathfrak c$ centres'
family: prufer-function-groups
hypothesis: [large]
hypothesis_phrase: '$A$ contains a compact set of cardinality $\mathfrak c$'
witness:
  A: '(Set.univ : Set ℝ)'
witness_proofs:
  large: TopologyByExample.PrueferFunction.large_full
example: 'the whole real line as the set of centres'
example_name: 'the pointwise function group of the full Prüfer half-plane'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.PrueferFunctionExamples
forms:
  subject: 'a pointwise function group for a compact set of $\mathfrak c$ centres and possibly further centres'
---
## Definition

In the [pointwise function group](../../families/prufer-function-groups/index.md)
$G_A$ suppose $A$ contains a compact set of cardinality $\mathfrak c$.
For example the [full Prüfer half-plane](../prufer-half-plane/index.md)
has $A=\mathbb R$, which contains $[0,1]$.

## Description

The group has a [point-countable $\pi$-base](../../families/prufer-function-groups/results/pi-base.md)
since $|A|=\mathfrak c$. Nevertheless [every set of tuples of distinct points
concentrated around the corresponding diagonal](../../families/prufer-function-groups/results/concentration.md)
in a finite power of $P_A$ is countable.

The group is [realcompact](../../families/prufer-function-groups/values/realcompact.md)
and satisfies the [countable chain condition](../../families/prufer-function-groups/values/ccc.md).
It has a [closed discrete subset of cardinality $\mathfrak c$](../../families/prufer-function-groups/values/large-closed-discrete.md)
and is neither [normal](../../families/prufer-function-groups/values/not-normal.md)
nor [countably paracompact](../../families/prufer-function-groups/values/not-countably-paracompact.md).
