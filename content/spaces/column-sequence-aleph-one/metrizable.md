---
value: independent
cases:
  - axioms: [~bounding-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.ColumnSequences.metrizable
  - axioms: [dominating-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.ColumnSequences.not_metrizable
---
For the [truncated dominating list](index.md), when
[$\mathfrak b>\aleph_1$](../../axioms/bounding-number-aleph-one.md)
there are [too few heights](../../families/column-sequences/results/small.md)
to be unbounded. When
[$\mathfrak d=\aleph_1$](../../axioms/dominating-number-aleph-one.md)
the entire [dominating list](../../theorems/column-sequence-domination.md)
is retained, so the heights have no common eventual bound.
The [metrizability criterion](../../families/column-sequences/results/metrizability.md)
gives the two conclusions. $\blacksquare$
