---
property: alpha-4
value: true
when: [t1-labels, four]
status: lean
lean: TopologyByExample.Alpha.Leading.lift
lean_proof: 'TopologyByExample.Alpha.Leading.lift (by simp) h_four e'
---
At $a$ the label of a positive step, extended by $r$ elsewhere, is
continuous. At $a$ this follows from the definition, and away from
$a$ it follows by [fixing a finite prefix](zero-dimensional.md).
Inside $N(a,X)$ this label determines membership in each $N(a,U)$.
Thus the [local coordinate theorem](../../../theorems/alpha-local-coordinate.md)
lifts $\alpha_4$ from $X$. $\blacksquare$
