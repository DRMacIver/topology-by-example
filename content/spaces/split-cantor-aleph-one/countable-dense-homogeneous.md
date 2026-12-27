---
value: independent
cases:
  - axioms: [martins-axiom-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.MartinPower.split_first
    lean_proof: 'TopologyByExample.MartinPower.split_first TopologyByExample.SplitPower.minimal TopologyByExample.SplitPower.FirstIndex TopologyByExample.SplitPower.mk_first'
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.SplitPower.SplitSet.index_no_cdh
    lean_proof: 'TopologyByExample.SplitPower.SplitSet.index_no_cdh TopologyByExample.SplitPower.minimal TopologyByExample.SplitPower.FirstIndex TopologyByExample.SplitPower.mk_first'
---
[Martin’s axiom at $\aleph_1$](../../families/split-cantor-powers/results/first-cdh.md)
gives homeomorphisms matching any two countable dense sets.
Under the [continuum hypothesis](../../families/split-cantor-powers/results/first-no-cdh.md)
the exponent is the continuum and there are two such sets
that cannot be matched. $\blacksquare$
