---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.ColumnSequences.size_eq
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.ColumnSequences.not_size_eq
---
The [cardinality](../../families/column-sequences/values/cardinality-aleph-one.md)
is $\aleph_1$. It equals $\mathfrak c$ exactly under the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
