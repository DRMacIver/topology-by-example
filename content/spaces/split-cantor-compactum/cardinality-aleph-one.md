---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.SplitPower.SplitSet.card_ch
    lean_proof: 'TopologyByExample.SplitPower.SplitSet.card_ch TopologyByExample.SplitPower.minimal Unit'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.SplitPower.SplitSet.card_not_ch
    lean_proof: 'TopologyByExample.SplitPower.SplitSet.card_not_ch TopologyByExample.SplitPower.minimal Unit'
---
The [cardinality](../../families/split-cantor-powers/values/cardinality-c.md)
equals $\mathfrak c$. This is $\aleph_1$ precisely under the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
