---
name: "Hyperconnected vector space of countable dimension with periodic motions and a compact test set"
family: periodic-motion-spaces
hypothesis: [affine, countable-basis, hyperconnected, test-set]
hypothesis_phrase: "the motions are affine, the basis is countable, the topology is hyperconnected and there is a compact test set"
witness:
  P: TopologyByExample.PeriodicMotion.Plan.mk false false false true
witness_proofs:
  affine: "rfl"
  countable-basis: "rfl"
  hyperconnected: "rfl"
  test-set: "rfl"
example: "the hyperconnected vector space of countable dimension with periodic motions and a compact test set"
example_name: "the hyperconnected vector space of countable dimension with periodic motions and a compact test set"
order: 4
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  module: TopologyByExample.Spaces.PeriodicMotion.Space
forms:
  subject: "the hyperconnected vector space of countable dimension with periodic motions and a compact test set"
---
## Definition

In the [family of spaces of periodic motions](../../families/periodic-motion-spaces/index.md), let $X$ be
the vector space $V$ over the algebraic closure of the field with three elements
with basis indexed by $\mathbb N$. The motions are the
affine motions. Take the hyperconnected topology that keeps
the set $\{p\}\cup S$ compact, where $p$ and $S$ are the point and the test set fixed there.

## Description

The space is [hyperconnected](../../families/periodic-motion-spaces/values/hyperconnected.md) and [countable](../../families/periodic-motion-spaces/values/countable.md).
Some homeomorphism [has no fixed point](../../families/periodic-motion-spaces/values/not-homeomorphism-fixed-point-property.md),
and the homeomorphism group is [uncountable](../../families/periodic-motion-spaces/values/not-countable-homeomorphism-group.md)
with [all elements of finite order](../../families/periodic-motion-spaces/values/torsion-homeomorphism-group.md).
With the compact-open topology this group is a [topological group](../../families/periodic-motion-spaces/values/compact-open-homeo-group.md).
