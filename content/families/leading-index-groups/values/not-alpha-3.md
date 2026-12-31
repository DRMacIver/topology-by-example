---
property: alpha-3
value: false
when: [t1-labels, isolated, not-three]
status: lean
lean: TopologyByExample.Alpha.Leading.group_iff
lean_proof: 'fun h ↦ h_not_three ((TopologyByExample.Alpha.Leading.group_iff (k := .three) h_isolated e (by simp)).mp h)'
---
The [transfer to the labels](../results/alpha.md) would give
$\alpha_3$ on $X$ if it held in the group. This contradicts the
hypothesis. $\blacksquare$
