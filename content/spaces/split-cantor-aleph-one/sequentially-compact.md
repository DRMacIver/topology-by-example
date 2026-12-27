---
value: independent
cases:
  - axioms: [~splitting-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.SplitPower.SplitSet.index_seq
    lean_proof: 'TopologyByExample.SplitPower.SplitSet.index_seq TopologyByExample.SplitPower.minimal TopologyByExample.SplitPower.FirstIndex TopologyByExample.SplitPower.mk_first'
  - axioms: [splitting-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.SplitPower.SplitSet.index_no_seq
    lean_proof: 'TopologyByExample.SplitPower.SplitSet.index_no_seq TopologyByExample.SplitPower.minimal TopologyByExample.SplitPower.FirstIndex TopologyByExample.SplitPower.mk_first'
---
By the [sequential compactness criterion](../../families/split-cantor-powers/results/sequential-compactness.md),
sequential compactness holds exactly when
$\mathfrak s>\aleph_1$. This is equivalent to
[$\mathfrak s\ne\aleph_1$](../../axioms/splitting-number-aleph-one.md)
since the splitting number is uncountable. $\blacksquare$
