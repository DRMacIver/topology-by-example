---
value: independent
cases:
  - axioms: [~splitting-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.MartinPower.split_pseudo
    lean_proof: 'TopologyByExample.MartinPower.split_pseudo TopologyByExample.SplitPower.minimal TopologyByExample.SplitPower.FirstIndex TopologyByExample.SplitPower.mk_first'
  - axioms: [splitting-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.MartinPower.split_no_pseudo
    lean_proof: 'TopologyByExample.MartinPower.split_no_pseudo TopologyByExample.SplitPower.minimal TopologyByExample.SplitPower.FirstIndex TopologyByExample.SplitPower.mk_first'
---
The [first uncountable power criterion](../../families/split-cantor-powers/results/pseudoradial.md)
gives pseudoradiality precisely when $\mathfrak s>\aleph_1$.
Since the [splitting number](../../axioms/splitting-number-aleph-one.md)
is uncountable, this means $\mathfrak s\ne\aleph_1$. $\blacksquare$
