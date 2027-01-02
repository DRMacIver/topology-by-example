---
name: "Hausdorff vector space of uncountable dimension with periodic motions"
family: periodic-motion-spaces
hypothesis: [affine, uncountable-basis, hausdorff, no-test-set]
hypothesis_phrase: "the motions are affine, the basis is uncountable, the topology is Hausdorff and there is no test set"
witness:
  P: TopologyByExample.PeriodicMotion.Plan.mk false true true false
witness_proofs:
  affine: "rfl"
  uncountable-basis: "rfl"
  hausdorff: "rfl"
  no-test-set: "rfl"
example: "the Hausdorff vector space of uncountable dimension with periodic motions"
example_name: "the Hausdorff vector space of uncountable dimension with periodic motions"
order: 5
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  module: TopologyByExample.Spaces.PeriodicMotion.Space
forms:
  subject: "the Hausdorff vector space of uncountable dimension with periodic motions"
---
## Definition

In the [family of spaces of periodic motions](../../families/periodic-motion-spaces/index.md), let $X$ be
the vector space $V$ over the algebraic closure of the field with three elements
with basis indexed by $\mathbb N\times\mathbb R$. The motions are the
affine motions. Take the Hausdorff topology in which all
compact sets are finite.

## Description

The space is [Hausdorff](../../families/periodic-motion-spaces/values/t2.md) and [not separable](../../families/periodic-motion-spaces/values/not-separable.md).
Some homeomorphism [has no fixed point](../../families/periodic-motion-spaces/values/not-homeomorphism-fixed-point-property.md),
and the homeomorphism group is [uncountable](../../families/periodic-motion-spaces/values/not-countable-homeomorphism-group.md)
with [all elements of finite order](../../families/periodic-motion-spaces/values/torsion-homeomorphism-group.md).
With the compact-open topology this group is [not a topological group](../../families/periodic-motion-spaces/values/not-compact-open-homeo-group.md).
