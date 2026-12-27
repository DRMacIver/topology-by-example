---
name: 'Bernstein section over a non-Baire base'
family: vertical-bernstein-sections
hypothesis: [not-baire]
order: 1
witness:
  A: 'TopologyByExample.CDHBernstein.fixed TopologyByExample.VerticalBernstein.V'
  S: 'TopologyByExample.VerticalBernstein.thin'
witness_proofs:
  not-baire: 'TopologyByExample.VerticalBernstein.countable_not_baire TopologyByExample.VerticalBernstein.thin_countable TopologyByExample.VerticalBernstein.thin_dense'
example: 'a Bernstein section over a countable dense subset of the complex plane'
construction: base
lean:
  module: TopologyByExample.Spaces.VerticalBernsteinStudy
forms:
  subject: 'a Bernstein section over a non-Baire base'
---
## Definition

Take the [vertical section](../../families/vertical-bernstein-sections/index.md)
of a Bernstein set in $\mathbb C^3$ over a non-Baire subspace of $\mathbb C$.
For example, take either side of a
[rigid Bernstein partition](../../families/bernstein-colors/results/rigid-partition.md)
and use a [countable dense base](../../families/vertical-bernstein-sections/results/countable.md).

## Description

Although the [fibres](../../families/vertical-bernstein-sections/results/fibres.md)
are Baire, the [section is not](../../families/vertical-bernstein-sections/values/not-baire.md).
