---
property: alpha-1
value: false
when: [half]
status: lean
lean: TopologyByExample.Alpha.Torus.Branch.alpha
lean_proof: 'fun hx ↦ h_half.2 ((TopologyByExample.Alpha.Torus.Branch.alpha h .one).mp hx)'
---
The [closed copy](../results/closed.md) of $X$ fails $\alpha_1$,
so [heredity](../../../theorems/alpha-properties-hereditary.md)
rules out $\alpha_1$ on $Y$. $\blacksquare$
