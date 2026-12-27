---
name: Prüfer surface with countably many centres
aliases: [Prüfer surface on the rationals]
family: prufer-surfaces
hypothesis: [countable]
order: 1
witness:
  A: 'Set.range ((↑) : ℚ → ℝ)'
witness_proofs:
  countable: TopologyByExample.Pruefer.countable_rationals
example: 'the rational centres $A=\mathbb Q$'
example_name: the Prüfer surface on the rationals
construction: base
lean:
  module: TopologyByExample.Spaces.PrueferExamples
forms:
  subject: a Prüfer surface with countably many centres
---
## Definition

Take the [partially Prüferised half-plane](../../families/prufer-surfaces/index.md)
$P_A$ for a countable subset $A$ of the real line, for example $A=\mathbb Q$.

## Description

The charts of the boundary lines and the upper half-plane together
give a [countable base](../../families/prufer-surfaces/values/second-countable.md).
The surface is [metrizable](../../families/prufer-surfaces/values/metrizable.md)
and is a [topological manifold with boundary](../../families/prufer-surfaces/values/manifold.md).
