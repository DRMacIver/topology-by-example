---
name: 'Pointwise functions on a Prüfer surface with $\aleph_1$ centres'
family: prufer-function-groups
hypothesis: [first]
hypothesis_phrase: '$|A|=\aleph_1$'
witness:
  A: TopologyByExample.PrueferFunction.first
witness_proofs:
  first: TopologyByExample.PrueferFunction.first_size
example: 'the range of an injection of $\omega_1$ into the real line'
example_name: 'the pointwise function group for a set of $\aleph_1$ centres'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.PrueferFunctionExamples
forms:
  subject: 'a pointwise function group for $\aleph_1$ centres'
---
## Definition

In the [pointwise function group](../../families/prufer-function-groups/index.md)
$G_A$ take $\aleph_1$ centres. Such a set $A$ exists since the
real line is uncountable.

## Description

The group has [density and tightness](../../families/prufer-function-groups/results/invariants.md)
$\aleph_1$ and [$\pi$-character](../../families/prufer-function-groups/results/weights.md)
$\mathfrak c$. It [admits a point-countable $\pi$-base](../../families/prufer-function-groups/results/first.md)
if and only if the [continuum hypothesis](../../axioms/ch.md) holds.
