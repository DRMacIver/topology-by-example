---
value: independent
cases:
  - axioms: [continuum-power-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.SplitPower.SplitSet.index_size
    lean_proof: 'fun h ↦ (TopologyByExample.SplitPower.SplitSet.index_size TopologyByExample.SplitPower.minimal TopologyByExample.SplitPower.FirstIndex TopologyByExample.SplitPower.mk_first).trans h'
  - axioms: [~continuum-power-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.SplitPower.SplitSet.index_size
    lean_proof: 'fun h e ↦ h ((TopologyByExample.SplitPower.SplitSet.index_size TopologyByExample.SplitPower.minimal TopologyByExample.SplitPower.FirstIndex TopologyByExample.SplitPower.mk_first).symm.trans e)'
---
The [cardinality](../../families/split-cantor-powers/results/first-size.md)
is $2^{\aleph_1}$. Thus the question is exactly whether
[$2^{\aleph_1}=\mathfrak c$](../../axioms/continuum-power-aleph-one.md). $\blacksquare$
