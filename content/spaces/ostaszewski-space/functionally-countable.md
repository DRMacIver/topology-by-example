---
value: true
status: lean
lean: TopologyByExample.HalfLineBridges.Example.original_countable
lean_proof: TopologyByExample.HalfLineBridges.Example.original_countable required_pos_diamond
---
## Proof

By the [closed-set dichotomy](results/closed.md), two uncountable
closed sets both have countable complements. They meet since $O$
is [uncountable](results/cardinality.md). The space is also
[perfectly normal](perfectly-normal.md) and [Hausdorff](t2.md).
Every continuous real function is therefore
[constant outside a countable set](../../theorems/intersecting-closed-sets-real-functions.md)
and so has countable range. $\blacksquare$
