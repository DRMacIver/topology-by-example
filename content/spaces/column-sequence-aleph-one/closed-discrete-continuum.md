---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.ColumnSequences.large_tips
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.ColumnSequences.no_large_set
---
The [closed discrete set of tips](../../families/column-sequences/results/tips.md)
has size $\aleph_1$, which is $\mathfrak c$ under the
[continuum hypothesis](../../axioms/ch.md). Otherwise even the
[whole space](cardinality-less-than-c.md) has size less than $\mathfrak c$. $\blacksquare$
