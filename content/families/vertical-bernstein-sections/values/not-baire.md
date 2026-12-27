---
property: baire
value: false
when: [not-baire]
status: lean
lean: TopologyByExample.VerticalBernstein.section_baire
lean_proof: 'mt (TopologyByExample.VerticalBernstein.section_baire A.property).mp h_not_baire'
---
Every dense open set in the base has dense open preimage.
Use the [category criterion](../results/category.md). $\blacksquare$
