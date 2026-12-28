---
value: independent
cases:
  - axioms: [tower-number-continuum]
    value: true
    status: lean
    lean: TopologyByExample.PsiPartitions.selectingSpace_c
    lean_proof: TopologyByExample.PsiPartitions.selectingSpace_c.mpr
  - axioms: [~tower-number-continuum]
    value: false
    status: lean
    lean: TopologyByExample.PsiPartitions.selectingSpace_c
    lean_proof: 'fun h e ↦ h (TopologyByExample.PsiPartitions.selectingSpace_c.mp e)'
---
The [cardinality of the space](../../families/psi-spaces/results/cardinality.md)
is the number of branches, namely $\mathfrak t$. Thus the stated
condition is equivalent to
[$\mathfrak t=\mathfrak c$](../../axioms/tower-number-continuum.md).
$\blacksquare$
