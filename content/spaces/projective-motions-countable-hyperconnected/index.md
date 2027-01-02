---
name: "Hyperconnected projective space of countable dimension with periodic motions"
family: periodic-motion-spaces
hypothesis: [projective, countable-basis, hyperconnected, no-test-set]
hypothesis_phrase: "the motions are projective, the basis is countable, the topology is hyperconnected and there is no test set"
witness:
  P: TopologyByExample.PeriodicMotion.Plan.mk true false false false
witness_proofs:
  projective: "rfl"
  countable-basis: "rfl"
  hyperconnected: "rfl"
  no-test-set: "rfl"
example: "the hyperconnected projective space of countable dimension with periodic motions"
example_name: "the hyperconnected projective space of countable dimension with periodic motions"
order: 10
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  module: TopologyByExample.Spaces.PeriodicMotion.Space
forms:
  subject: "the hyperconnected projective space of countable dimension with periodic motions"
---
## Definition

In the [family of spaces of periodic motions](../../families/periodic-motion-spaces/index.md), let $X$ be
the set of lines through $0$ in the vector space $V$ over the algebraic closure of the field with three elements
with basis indexed by $\mathbb N$. The motions are the
linear motions, acting on lines. Take the hyperconnected topology in which all
compact sets are finite.

## Description

The space is [hyperconnected](../../families/periodic-motion-spaces/values/hyperconnected.md) and [countable](../../families/periodic-motion-spaces/values/countable.md).
Every homeomorphism has a [fixed point](../../families/periodic-motion-spaces/values/homeomorphism-fixed-point-property.md),
and the homeomorphism group is [uncountable](../../families/periodic-motion-spaces/values/not-countable-homeomorphism-group.md)
with [all elements of finite order](../../families/periodic-motion-spaces/values/torsion-homeomorphism-group.md).
With the compact-open topology this group is [not a topological group](../../families/periodic-motion-spaces/values/not-compact-open-homeo-group.md).
