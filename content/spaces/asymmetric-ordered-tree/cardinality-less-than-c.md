---
value: independent
cases:
- axioms: [ch]
  value: false
  status: lean
  lean: TopologyByExample.FilterTree.Asymmetric.not_less_of_ch
- axioms: [~ch]
  value: true
  status: lean
  lean: TopologyByExample.FilterTree.Asymmetric.less_of_not_ch
---
The tree has [size $\aleph_1$](cardinality-aleph-one.md), which
is at most $\mathfrak c$ and strictly smaller precisely when
[CH](../../axioms/ch.md) fails. $\blacksquare$
