---
value: independent
cases:
  - axioms: [~bounding-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.MartinPower.split_yes_alpha
    lean_proof: 'TopologyByExample.MartinPower.split_yes_alpha TopologyByExample.SplitPower.minimal TopologyByExample.SplitPower.FirstIndex TopologyByExample.SplitPower.mk_first TopologyByExample.Alpha.Kind.half'
  - axioms: [bounding-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.MartinPower.split_no_alpha
    lean_proof: 'TopologyByExample.MartinPower.split_no_alpha TopologyByExample.SplitPower.minimal TopologyByExample.SplitPower.FirstIndex TopologyByExample.SplitPower.mk_first TopologyByExample.Alpha.Kind.half'
---
The [criterion for powers](../../families/split-cantor-powers/results/alpha.md)
gives $\alpha_{1.5}$ exactly when $\aleph_1<\mathfrak b$.
Since the [bounding number](../../axioms/bounding-number-aleph-one.md)
is uncountable, this is equivalent to $\mathfrak b\ne\aleph_1$. $\blacksquare$
