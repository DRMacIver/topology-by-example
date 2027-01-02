---
name: "Boolean direct sum with the radial topology"
family: radial-boolean-sums
hypothesis: [origin-kept]
hypothesis_phrase: 'the origin belongs to the space'
witness:
  origin: "true"
witness_proofs:
  origin-kept: "rfl"
example: "the Boolean direct sum with the radial topology"
example_name: "the Boolean direct sum with the radial topology"
order: 1
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.RadialTopology.BooleanSum.not_t2Space, lean_proof: "(not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.RadialTopology.BooleanSum.not_t2Space (inferInstance : T2Space (TopologyByExample.RadialTopology.BooleanSum true))).to_nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.RadialTopology.BooleanSum.not_t2Space, lean_proof: "not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.RadialTopology.BooleanSum.not_t2Space (inferInstance : T2Space (TopologyByExample.RadialTopology.BooleanSum true))"}
lean:
  module: TopologyByExample.Spaces.RadialTopology.Spaces
forms:
  subject: "the Boolean direct sum with the radial topology"
---
## Definition

This is the whole Boolean direct sum $V$ with its [radial topology](../../families/radial-boolean-sums/index.md).

## Description

The space is [hyperconnected](../../families/radial-boolean-sums/values/hyperconnected.md), [strongly locally homogeneous](../../families/radial-boolean-sums/values/strongly-locally-homogeneous.md) and [not separable](../../families/radial-boolean-sums/values/not-separable.md). [Every homeomorphism has finite order](../../families/radial-boolean-sums/values/torsion-homeomorphism-group.md), and
[the translations have no fixed points](../../families/radial-boolean-sums/values/not-homeomorphism-fixed-point-property.md).
