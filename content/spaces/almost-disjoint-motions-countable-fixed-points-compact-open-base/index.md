---
name: "Noncompact almost disjoint motion space with a base of compact open sets, countable homeomorphism group with fixed points"
family: almost-disjoint-motion-spaces
hypothesis: [fixed-points, no-products, all-thin]
hypothesis_phrase: '$X_0=\{0\}$ and $G=\Gamma$, the system is constructed without infinite products, and all subsets of the reserved set are thin'
witness:
  free: "false"
  many: "false"
  k: "TopologyByExample.AlmostDisjointMotion.ReserveFilter.all"
witness_proofs:
  fixed-points: "rfl"
  no-products: "rfl"
  all-thin: "rfl"
example: "the noncompact almost disjoint motion space with a base of compact open sets, countable homeomorphism group with fixed points"
example_name: "the noncompact almost disjoint motion space with a base of compact open sets, countable homeomorphism group with fixed points"
order: 3
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space, lean_proof: "(not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space (inferInstance : T2Space (TopologyByExample.AlmostDisjointMotion.MotionSpace false false TopologyByExample.AlmostDisjointMotion.ReserveFilter.all))).to_nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space, lean_proof: "not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space (inferInstance : T2Space (TopologyByExample.AlmostDisjointMotion.MotionSpace false false TopologyByExample.AlmostDisjointMotion.ReserveFilter.all))"}
lean:
  module: TopologyByExample.Spaces.AlmostDisjointMotion.Spaces
forms:
  subject: "the noncompact almost disjoint motion space with a base of compact open sets, countable homeomorphism group with fixed points"
---
## Definition

This is the [almost disjoint motion space](../../families/almost-disjoint-motion-spaces/index.md) for which $X_0=\{0\}$ and $G=\Gamma$, the system is constructed without infinite products, and all subsets of the reserved set are thin.

## Description

The space is [not compact](../../families/almost-disjoint-motion-spaces/values/not-compact.md), and it has a [base of compact open sets](../../families/almost-disjoint-motion-spaces/values/compact-open-basis.md). The homeomorphism group is [countable](../../families/almost-disjoint-motion-spaces/values/countable-homeomorphism-group.md), and [each of its elements has finite order](../../families/almost-disjoint-motion-spaces/values/torsion-homeomorphism-group.md). Every homeomorphism [has a fixed point](../../families/almost-disjoint-motion-spaces/values/homeomorphism-fixed-point-property.md).
