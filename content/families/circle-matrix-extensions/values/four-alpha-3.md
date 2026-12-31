---
property: alpha-3
value: false
when: [four]
status: lean
lean: TopologyByExample.Alpha.Torus.Branch.alpha
lean_proof: 'fun hx ↦ h_four.2 ((TopologyByExample.Alpha.Torus.Branch.alpha h .three).mp hx)'
---
The [closed copy](../results/closed.md) of $X$ fails $\alpha_3$,
so [heredity](../../../theorems/alpha-properties-hereditary.md)
rules out $\alpha_3$ on $Y$. $\blacksquare$
