---
property: alpha-1-5
value: true
when: [half]
status: lean
lean: TopologyByExample.Alpha.Torus.Branch.alpha
lean_proof: '(TopologyByExample.Alpha.Torus.Branch.alpha h .half).mpr h_half.1'
---
By hypothesis $X$ has $\alpha_{1.5}$. This
[transfers to $Y$](../results/alpha.md), since taking traces on
a fibre preserves disjointness of the input sets. $\blacksquare$
