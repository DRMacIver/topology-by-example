---
name: 'Compact weakly first countable $\alpha_{3}$ space failing $\alpha_{2}$ with a focal point'
family: focal-psi-spaces
hypothesis: []
order: 3
witness:
  A: TopologyByExample.Alpha.RootedPsi.third
example: 'an almost disjoint family representing the empty word of the tree of increasing words'
example_name: 'the focal extension representing the empty word of the tree of increasing words'
construction: base
lean:
  module: TopologyByExample.Spaces.RootedPsi
forms:
  subject: 'the focal extension representing the empty word of the tree of increasing words'
---
## Definition

Take the [tree of increasing words](../increasing-word-tree/index.md).
Identify its countably infinite underlying set with $\mathbb N$ and
choose a maximal almost disjoint family among the infinite sets
converging to its empty word. Form the corresponding
[Ψ-space with two additional points](../../families/focal-psi-spaces/index.md).

## Description

This space has [$\alpha_{3}$](alpha-3.md) and
[fails $\alpha_{2}$](alpha-2.md). It has
[weak first countability](../../families/focal-psi-spaces/values/weakly-first-countable.md)
and the [Fréchet–Urysohn property](../../families/focal-psi-spaces/values/frechet-urysohn.md)
along with [coherence](../../families/focal-psi-spaces/values/coherent.md)
and a [focal point](../../families/focal-psi-spaces/values/has-focal-point.md).
