---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.SplitPower.SplitSet.index_beta
    lean_proof: 'TopologyByExample.SplitPower.SplitSet.index_beta TopologyByExample.SplitPower.minimal TopologyByExample.SplitPower.FirstIndex TopologyByExample.SplitPower.mk_first'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.SplitPower.SplitSet.index_no_beta
    lean_proof: 'TopologyByExample.SplitPower.SplitSet.index_no_beta TopologyByExample.SplitPower.minimal TopologyByExample.SplitPower.FirstIndex TopologyByExample.SplitPower.mk_first'
---
By the [criterion for a copy of $\beta\mathbb N$](../../families/split-cantor-powers/results/beta.md)
such a copy exists exactly if $\mathfrak c\leq\aleph_1$, that is,
under the [continuum hypothesis](../../axioms/ch.md). $\blacksquare$
