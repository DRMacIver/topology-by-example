---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.BoundaryGerms.shrinking_of_ch
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.BoundaryGerms.not_shrinking_of_not_ch
---
## Proof

The space is [locally countable](locally-countable.md),
[ultranormal](ultranormal.md), Hausdorff and
[countably paracompact](countably-paracompact.md). The
continuous bijection to Cantor space satisfies the common closure condition
by [simultaneous accumulation](results/simultaneous.md).

The [exact bound for shrinking](../../theorems/common-closure-shrinking-criterion.md)
therefore applies. The space is shrinking precisely when its
cardinality is at most $\aleph_1$. Since that cardinality is
[$\mathfrak c$](cardinality-c.md), this is equivalent to the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
