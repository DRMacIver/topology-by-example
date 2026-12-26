---
value: independent
cases:
  - axioms: [~bounding-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.ColumnSequences.pseudonormal
  - axioms: [dominating-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.ColumnSequences.not_pseudonormal
---
[Pseudonormality](../../families/column-sequences/results/pseudonormality.md)
is equivalent to boundedness of the heights. The
[truncated list](metrizable.md) is bounded when $\mathfrak b>\aleph_1$
and unbounded when $\mathfrak d=\aleph_1$. $\blacksquare$
