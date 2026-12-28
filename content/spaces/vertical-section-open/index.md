---
name: 'Open section of a Bernstein set with a controlling group'
family: vertical-bernstein-sections
requires: [ch]
hypothesis: [controlled, punctured]
order: 2
witness:
  A: 'TopologyByExample.VerticalBernstein.chosen required_pos_ch'
  S: 'TopologyByExample.VerticalBernstein.nonzero'
witness_proofs:
  controlled: 'TopologyByExample.VerticalBernstein.chosen_managed required_pos_ch'
  punctured: 'rfl'
example: 'a Bernstein set with a controlling group, with the zero fibre removed'
construction: base
lean:
  module: TopologyByExample.Spaces.VerticalBernsteinStudy
forms:
  subject: 'the open section of a Bernstein set with a controlling group'
---
## Definition

Take a [Bernstein set with a controlling group](../../families/vertical-bernstein-sections/index.md)
in $\mathbb C^3$ and remove the points whose first coordinate is zero.
The [construction](../../families/vertical-bernstein-sections/results/construction.md)
uses [CH](../../axioms/ch.md).

## Description

The original space is [connected and countable dense homogeneous](../../families/vertical-bernstein-sections/results/ambient.md).
The open subspace remains [connected](../../families/vertical-bernstein-sections/results/open-subspace.md)
and [homogeneous](../../families/vertical-bernstein-sections/values/homogeneous.md).
Homeomorphisms [respect the partition into fibres](../../families/vertical-bernstein-sections/results/scaling.md),
so [two countable dense sets need not be equivalent](../../families/vertical-bernstein-sections/values/not-cdh.md).
