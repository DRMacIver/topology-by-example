---
property: has-cut-point
value: false
status: lean
lean: TopologyByExample.isJordanCurve_juliaSet_iff_no_cut
when: [locally-connected, one-component]
lean_proof: '(TopologyByExample.isJordanCurve_juliaSet_iff_no_cut.mp (TopologyByExample.QuadraticJuliaSets.jordan h_locally_connected h_one_component)).2'
---
The [circle criterion](../results/circle.md) gives a Jordan curve. Removing a point leaves an open arc. $\blacksquare$
