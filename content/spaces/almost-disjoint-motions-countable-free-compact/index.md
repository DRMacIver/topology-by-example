---
name: "Compact almost disjoint motion space, countable homeomorphism group with a free element"
family: almost-disjoint-motion-spaces
hypothesis: [free-motion, no-products, no-thin-sets]
hypothesis_phrase: '$X_0=\{0,1\}$ and $G=\Gamma$, the system is constructed without infinite products, and only the empty set is thin'
witness:
  free: "true"
  many: "false"
  k: "TopologyByExample.AlmostDisjointMotion.ReserveFilter.trivial"
witness_proofs:
  free-motion: "rfl"
  no-products: "rfl"
  no-thin-sets: "rfl"
example: "the compact almost disjoint motion space, countable homeomorphism group with a free element"
example_name: "the compact almost disjoint motion space, countable homeomorphism group with a free element"
order: 4
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space, lean_proof: "(not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space (inferInstance : T2Space (TopologyByExample.AlmostDisjointMotion.MotionSpace true false TopologyByExample.AlmostDisjointMotion.ReserveFilter.trivial))).to_nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space, lean_proof: "not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space (inferInstance : T2Space (TopologyByExample.AlmostDisjointMotion.MotionSpace true false TopologyByExample.AlmostDisjointMotion.ReserveFilter.trivial))"}
lean:
  module: TopologyByExample.Spaces.AlmostDisjointMotion.Spaces
forms:
  subject: "the compact almost disjoint motion space, countable homeomorphism group with a free element"
---
## Definition

This is the [almost disjoint motion space](../../families/almost-disjoint-motion-spaces/index.md) for which $X_0=\{0,1\}$ and $G=\Gamma$, the system is constructed without infinite products, and only the empty set is thin.

## Description

The space is [compact](../../families/almost-disjoint-motion-spaces/values/compact.md), and it has a [base of compact open sets](../../families/almost-disjoint-motion-spaces/values/compact-open-basis.md). The homeomorphism group is [countable](../../families/almost-disjoint-motion-spaces/values/countable-homeomorphism-group.md), and [each of its elements has finite order](../../families/almost-disjoint-motion-spaces/values/torsion-homeomorphism-group.md). Some homeomorphism [has no fixed point](../../families/almost-disjoint-motion-spaces/values/not-homeomorphism-fixed-point-property.md).
