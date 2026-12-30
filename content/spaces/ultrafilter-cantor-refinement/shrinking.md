---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.UltrafilterRows.shrinking_of_ch
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.UltrafilterRows.not_shrinking
---
## Proof

The space is [locally countable](locally-countable.md),
[ultranormal](ultranormal.md), [submetrizable](submetrizable.md)
and [countably paracompact](countably-paracompact.md). In particular
it is normal Hausdorff and countably metacompact. The
[common closure property](results/common-closure.md) gives the
[exact size criterion](../../theorems/common-closure-shrinking-criterion.md)
for shrinking. Since its [size is $\mathfrak c$](cardinality-c.md),
this says precisely that [CH](../../axioms/ch.md) holds.

In fact when CH fails, the
[increasing open cover](../../theorems/common-closure-thin-cover.md)
already cannot shrink. Each set of a shrinking would have countable
closure, and $\aleph_1$ such sets could not cover the space. $\blacksquare$
