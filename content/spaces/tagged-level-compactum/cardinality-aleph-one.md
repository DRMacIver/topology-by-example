---
value: independent
cases:
  - axioms: [bounding-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.TaggedLevels.Compactum.cardinality_aleph_one
  - axioms: [~bounding-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.TaggedLevels.Compactum.not_cardinality_aleph_one
---
The compactum [has size $\mathfrak b$](results/derivatives.md).
Thus it has size $\aleph_1$ precisely when
[$\mathfrak b=\aleph_1$](../../axioms/bounding-number-aleph-one.md). $\blacksquare$
