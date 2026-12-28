---
value: independent
cases:
  - axioms: [dominating-number-aleph-one, ~ch]
    value: true
    status: lean
    lean: TopologyByExample.LeastDominating.small
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.LeastDominating.not_small
---
When $\mathfrak d=\aleph_1<\mathfrak c$, the family has
[cardinality $\aleph_1$](cardinality-aleph-one.md), strictly below
the continuum. Under [CH](../../axioms/ch.md) the same cardinality
is the continuum, since [CH gives $\mathfrak d=\aleph_1$](../../theorems/ch-implies-dominating-number-aleph-one.md).
$\blacksquare$
