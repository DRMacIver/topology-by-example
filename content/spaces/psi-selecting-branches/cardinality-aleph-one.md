---
value: independent
cases:
  - axioms: [tower-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.PsiPartitions.selectingSpace_aleph
    lean_proof: TopologyByExample.PsiPartitions.selectingSpace_aleph.mpr
  - axioms: [~tower-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.PsiPartitions.selectingSpace_aleph
    lean_proof: 'fun h e ↦ h (TopologyByExample.PsiPartitions.selectingSpace_aleph.mp e)'
---
The [cardinality of the space](../../families/psi-spaces/results/cardinality.md)
is the number of branches, namely $\mathfrak t$. Thus the stated
condition is equivalent to
[$\mathfrak t=\aleph_1$](../../axioms/tower-number-aleph-one.md).
$\blacksquare$
