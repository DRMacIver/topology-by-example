---
property: alpha-2
value: false
when: [three]
status: lean
lean: TopologyByExample.Alpha.Torus.Branch.alpha
lean_proof: 'fun hx ↦ h_three.2 ((TopologyByExample.Alpha.Torus.Branch.alpha h .two).mp hx)'
---
The [closed copy](../results/closed.md) of $X$ fails $\alpha_2$,
so [heredity](../../../theorems/alpha-properties-hereditary.md)
rules out $\alpha_2$ on $Y$. $\blacksquare$
