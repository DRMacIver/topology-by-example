---
name: "Compact almost disjoint motion space, uncountable homeomorphism group with fixed points"
family: almost-disjoint-motion-spaces
hypothesis: [fixed-points, infinite-products, no-thin-sets]
hypothesis_phrase: '$X_0=\{0,1\}$ and $G=\ker\rho_0$, the system is constructed with infinite products, and only the empty set is thin'
witness:
  free: "false"
  many: "true"
  k: "TopologyByExample.AlmostDisjointMotion.ReserveFilter.trivial"
witness_proofs:
  fixed-points: "rfl"
  infinite-products: "rfl"
  no-thin-sets: "rfl"
example: "the compact almost disjoint motion space, uncountable homeomorphism group with fixed points"
example_name: "the compact almost disjoint motion space, uncountable homeomorphism group with fixed points"
order: 7
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space, lean_proof: "(not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space (inferInstance : T2Space (TopologyByExample.AlmostDisjointMotion.MotionSpace false true TopologyByExample.AlmostDisjointMotion.ReserveFilter.trivial))).to_nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space, lean_proof: "not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space (inferInstance : T2Space (TopologyByExample.AlmostDisjointMotion.MotionSpace false true TopologyByExample.AlmostDisjointMotion.ReserveFilter.trivial))"}
lean:
  module: TopologyByExample.Spaces.AlmostDisjointMotion.Spaces
forms:
  subject: "the compact almost disjoint motion space, uncountable homeomorphism group with fixed points"
---
## Definition

This is the [almost disjoint motion space](../../families/almost-disjoint-motion-spaces/index.md) for which $X_0=\{0,1\}$ and $G=\ker\rho_0$, the system is constructed with infinite products, and only the empty set is thin.

## Description

The space is [compact](../../families/almost-disjoint-motion-spaces/values/compact.md), and it has a [base of compact open sets](../../families/almost-disjoint-motion-spaces/values/compact-open-basis.md). The homeomorphism group is [uncountable](../../families/almost-disjoint-motion-spaces/values/not-countable-homeomorphism-group.md), and [each of its elements has finite order](../../families/almost-disjoint-motion-spaces/values/torsion-homeomorphism-group.md). Every homeomorphism [has a fixed point](../../families/almost-disjoint-motion-spaces/values/homeomorphism-fixed-point-property.md).
