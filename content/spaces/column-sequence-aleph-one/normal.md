---
value: independent
cases:
  - axioms: [~bounding-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.ColumnSequences.normal
  - axioms: [dominating-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.ColumnSequences.not_normal
---
When $\mathfrak b>\aleph_1$ the space is
[metrizable](metrizable.md) and hence normal. When $\mathfrak d=\aleph_1$
even [pseudonormality](pseudonormal.md) fails. $\blacksquare$
