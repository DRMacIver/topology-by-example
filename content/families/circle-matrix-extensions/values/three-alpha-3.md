---
property: alpha-3
value: true
when: [three]
status: lean
lean: TopologyByExample.Alpha.Torus.Branch.alpha
lean_proof: '(TopologyByExample.Alpha.Torus.Branch.alpha h .three).mpr h_three.1.three'
---
By hypothesis $X$ has the Ramsey property, which
[implies $\alpha_3$](../../../theorems/ramsey-implies-alpha-3.md).
This property [passes to $Y$](../results/alpha.md). $\blacksquare$
