---
name: "Twice-punctured periodic Boolean group with the topology of dense open sets"
family: dense-open-punctured-boolean-groups
hypothesis: [two-points]
hypothesis_phrase: 'exactly two points are removed'
witness:
  F: "(TopologyByExample.PeriodicBooleanGroup.exists_card 2).choose"
witness_proofs:
  two-points: "(TopologyByExample.PeriodicBooleanGroup.exists_card 2).choose_spec"
example: "the twice-punctured periodic Boolean group with the topology of dense open sets"
example_name: "the twice-punctured periodic Boolean group with the topology of dense open sets"
order: 2
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.PeriodicBooleanGroup.PuncturedDenseOpen.not_t2Space, lean_proof: "not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.PeriodicBooleanGroup.PuncturedDenseOpen.not_t2Space (inferInstance : T2Space (TopologyByExample.PeriodicBooleanGroup.PuncturedDenseOpen ((TopologyByExample.PeriodicBooleanGroup.exists_card 2).choose)))"}
lean:
  module: TopologyByExample.Spaces.PeriodicBooleanGroup.PuncturedDenseOpen
forms:
  subject: "the twice-punctured periodic Boolean group with the topology of dense open sets"
---
## Definition

This is the [punctured periodic Boolean group with the topology of dense open sets](../../families/dense-open-punctured-boolean-groups/index.md) for a set $F$ with two elements. So two points are removed from the group.

## Description

The space is [hyperconnected](../../families/dense-open-punctured-boolean-groups/values/hyperconnected.md), [strongly locally homogeneous](../../families/dense-open-punctured-boolean-groups/values/strongly-locally-homogeneous.md) and [strongly 2-homogeneous](../../families/dense-open-punctured-boolean-groups/values/strongly-2-homogeneous.md), and
[every homeomorphism has finite order](../../families/dense-open-punctured-boolean-groups/values/torsion-homeomorphism-group.md). [The translation that exchanges the two removed points](../../families/dense-open-punctured-boolean-groups/values/not-homeomorphism-fixed-point-property.md) has no fixed point.
