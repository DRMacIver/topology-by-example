---
name: "Almost disjoint motion space, given by an ultrafilter, countable homeomorphism group with a free element"
family: almost-disjoint-motion-spaces
hypothesis: [free-motion, no-products, ultrafilter]
hypothesis_phrase: '$X_0=\{0,1\}$ and $G=\Gamma$, the system is constructed without infinite products, and the thin sets are given by an ultrafilter'
witness:
  free: "true"
  many: "false"
  k: "TopologyByExample.AlmostDisjointMotion.ReserveFilter.ultrafilter"
witness_proofs:
  free-motion: "rfl"
  no-products: "rfl"
  ultrafilter: "rfl"
example: "the almost disjoint motion space, given by an ultrafilter, countable homeomorphism group with a free element"
example_name: "the almost disjoint motion space, given by an ultrafilter, countable homeomorphism group with a free element"
order: 5
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space, lean_proof: "(not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space (inferInstance : T2Space (TopologyByExample.AlmostDisjointMotion.MotionSpace true false TopologyByExample.AlmostDisjointMotion.ReserveFilter.ultrafilter))).to_nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space, lean_proof: "not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space (inferInstance : T2Space (TopologyByExample.AlmostDisjointMotion.MotionSpace true false TopologyByExample.AlmostDisjointMotion.ReserveFilter.ultrafilter))"}
lean:
  module: TopologyByExample.Spaces.AlmostDisjointMotion.Spaces
forms:
  subject: "the almost disjoint motion space, given by an ultrafilter, countable homeomorphism group with a free element"
---
## Definition

This is the [almost disjoint motion space](../../families/almost-disjoint-motion-spaces/index.md) for which $X_0=\{0,1\}$ and $G=\Gamma$, the system is constructed without infinite products, and the thin sets are given by an ultrafilter.

## Description

The space is [not compact](../../families/almost-disjoint-motion-spaces/values/not-compact.md). The compact-open topology [does not make its homeomorphism group a topological group](../../families/almost-disjoint-motion-spaces/values/not-compact-open-homeo-group.md). The homeomorphism group is [countable](../../families/almost-disjoint-motion-spaces/values/countable-homeomorphism-group.md), and [each of its elements has finite order](../../families/almost-disjoint-motion-spaces/values/torsion-homeomorphism-group.md). Some homeomorphism [has no fixed point](../../families/almost-disjoint-motion-spaces/values/not-homeomorphism-fixed-point-property.md).
