---
value: independent
cases:
  - axioms: [splitting-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.DirectionalInterval.not_seqCompact_aleph_one
  - axioms: [~splitting-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.DirectionalInterval.seqCompact_aleph_one
---
By the [sequential compactness criterion](../../families/directional-interval-powers/results/sequential-compactness.md)
the power is sequentially compact precisely when $\aleph_1<\mathfrak s$.
The [splitting number](../../axioms/splitting-number-aleph-one.md)
is at least $\aleph_1$. Both equality and strict inequality are
consistent relative to ZFC. $\blacksquare$
