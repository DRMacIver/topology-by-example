---
name: "Punctured Boolean direct sum with the radial topology"
family: radial-boolean-sums
hypothesis: [origin-deleted]
hypothesis_phrase: 'the origin is deleted'
witness:
  origin: "false"
witness_proofs:
  origin-deleted: "rfl"
example: "the punctured Boolean direct sum with the radial topology"
example_name: "the punctured Boolean direct sum with the radial topology"
order: 2
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.RadialTopology.BooleanSum.not_t2Space, lean_proof: "(not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.RadialTopology.BooleanSum.not_t2Space (inferInstance : T2Space (TopologyByExample.RadialTopology.BooleanSum false))).to_nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.RadialTopology.BooleanSum.not_t2Space, lean_proof: "not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.RadialTopology.BooleanSum.not_t2Space (inferInstance : T2Space (TopologyByExample.RadialTopology.BooleanSum false))"}
lean:
  module: TopologyByExample.Spaces.RadialTopology.Spaces
forms:
  subject: "the punctured Boolean direct sum with the radial topology"
---
## Definition

This is the set $V\setminus\{0\}$ of nonzero elements of the Boolean direct sum with its [radial topology](../../families/radial-boolean-sums/index.md).

## Description

The space is [hyperconnected](../../families/radial-boolean-sums/values/hyperconnected.md), [strongly locally homogeneous](../../families/radial-boolean-sums/values/strongly-locally-homogeneous.md) and [not separable](../../families/radial-boolean-sums/values/not-separable.md). [Every homeomorphism has finite order](../../families/radial-boolean-sums/values/torsion-homeomorphism-group.md) and
[a fixed point](../../families/radial-boolean-sums/values/homeomorphism-fixed-point-property.md).
