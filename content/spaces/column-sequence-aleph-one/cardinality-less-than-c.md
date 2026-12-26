---
value: independent
cases:
  - axioms: [~ch]
    value: true
    status: lean
    lean: TopologyByExample.ColumnSequences.size_lt
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.ColumnSequences.not_size_lt
---
The [cardinality](../../families/column-sequences/values/cardinality-aleph-one.md)
is $\aleph_1$. This is strictly smaller than $\mathfrak c$ exactly
when the [continuum hypothesis](../../axioms/ch.md) fails. $\blacksquare$
