---
name: "Almost disjoint motion space, given by an ultrafilter, countable homeomorphism group with fixed points"
family: almost-disjoint-motion-spaces
hypothesis: [fixed-points, no-products, ultrafilter]
hypothesis_phrase: '$X_0=\{0\}$ and $G=\Gamma$, the system is constructed without infinite products, and the thin sets are given by an ultrafilter'
witness:
  free: "false"
  many: "false"
  k: "TopologyByExample.AlmostDisjointMotion.ReserveFilter.ultrafilter"
witness_proofs:
  fixed-points: "rfl"
  no-products: "rfl"
  ultrafilter: "rfl"
example: "the almost disjoint motion space, given by an ultrafilter, countable homeomorphism group with fixed points"
example_name: "the almost disjoint motion space, given by an ultrafilter, countable homeomorphism group with fixed points"
order: 2
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space, lean_proof: "(not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space (inferInstance : T2Space (TopologyByExample.AlmostDisjointMotion.MotionSpace false false TopologyByExample.AlmostDisjointMotion.ReserveFilter.ultrafilter))).to_nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space, lean_proof: "not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.AlmostDisjointMotion.MotionSpace.not_t2Space (inferInstance : T2Space (TopologyByExample.AlmostDisjointMotion.MotionSpace false false TopologyByExample.AlmostDisjointMotion.ReserveFilter.ultrafilter))"}
lean:
  module: TopologyByExample.Spaces.AlmostDisjointMotion.Spaces
forms:
  subject: "the almost disjoint motion space, given by an ultrafilter, countable homeomorphism group with fixed points"
---
## Definition

This is the [almost disjoint motion space](../../families/almost-disjoint-motion-spaces/index.md) for which $X_0=\{0\}$ and $G=\Gamma$, the system is constructed without infinite products, and the thin sets are given by an ultrafilter.

## Description

The space is [not compact](../../families/almost-disjoint-motion-spaces/values/not-compact.md). The compact-open topology [does not make its homeomorphism group a topological group](../../families/almost-disjoint-motion-spaces/values/not-compact-open-homeo-group.md). The homeomorphism group is [countable](../../families/almost-disjoint-motion-spaces/values/countable-homeomorphism-group.md), and [each of its elements has finite order](../../families/almost-disjoint-motion-spaces/values/torsion-homeomorphism-group.md). Every homeomorphism [has a fixed point](../../families/almost-disjoint-motion-spaces/values/homeomorphism-fixed-point-property.md).
