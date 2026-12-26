---
value: independent
cases:
  - axioms: [~bounding-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.ColumnSequences.countablyParacompact
  - axioms: [dominating-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.ColumnSequences.not_countablyParacompact
---
[Countable paracompactness](../../families/column-sequences/results/countable-paracompactness.md)
and [metrizability](../../families/column-sequences/results/metrizability.md)
both ask for a single eventual bound. The bound
[exists when $\mathfrak b>\aleph_1$ and fails when $\mathfrak d=\aleph_1$](metrizable.md). $\blacksquare$
