---
property: alpha-2
value: false
when: [t1-labels, isolated, not-two]
status: lean
lean: TopologyByExample.Alpha.Leading.group_iff
lean_proof: 'fun h ↦ h_not_two ((TopologyByExample.Alpha.Leading.group_iff (k := .two) h_isolated e (by simp)).mp h)'
---
If the group had $\alpha_2$, the
[transfer to the labels](../results/alpha.md) would give $\alpha_2$
on $X$, contrary to the hypothesis. $\blacksquare$
