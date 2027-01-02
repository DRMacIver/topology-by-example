---
name: "Once-punctured periodic Boolean group with the topology of dense open sets"
family: dense-open-punctured-boolean-groups
hypothesis: [one-point]
hypothesis_phrase: 'exactly one point is removed'
witness:
  F: "(TopologyByExample.PeriodicBooleanGroup.exists_card 1).choose"
witness_proofs:
  one-point: "(TopologyByExample.PeriodicBooleanGroup.exists_card 1).choose_spec"
example: "the once-punctured periodic Boolean group with the topology of dense open sets"
example_name: "the once-punctured periodic Boolean group with the topology of dense open sets"
order: 1
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.PeriodicBooleanGroup.PuncturedDenseOpen.not_t2Space, lean_proof: "not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.PeriodicBooleanGroup.PuncturedDenseOpen.not_t2Space (inferInstance : T2Space (TopologyByExample.PeriodicBooleanGroup.PuncturedDenseOpen ((TopologyByExample.PeriodicBooleanGroup.exists_card 1).choose)))"}
lean:
  module: TopologyByExample.Spaces.PeriodicBooleanGroup.PuncturedDenseOpen
forms:
  subject: "the once-punctured periodic Boolean group with the topology of dense open sets"
---
## Definition

This is the [punctured periodic Boolean group with the topology of dense open sets](../../families/dense-open-punctured-boolean-groups/index.md) for a set $F$ with one element. So one point is removed from the group.

## Description

The space is [hyperconnected](../../families/dense-open-punctured-boolean-groups/values/hyperconnected.md), [strongly locally homogeneous](../../families/dense-open-punctured-boolean-groups/values/strongly-locally-homogeneous.md) and [strongly 2-homogeneous](../../families/dense-open-punctured-boolean-groups/values/strongly-2-homogeneous.md), and
[every homeomorphism has finite order](../../families/dense-open-punctured-boolean-groups/values/torsion-homeomorphism-group.md). [Every homeomorphism has a fixed point](../../families/dense-open-punctured-boolean-groups/values/homeomorphism-fixed-point-property.md): it is the identity near the removed point, in the group topology.
