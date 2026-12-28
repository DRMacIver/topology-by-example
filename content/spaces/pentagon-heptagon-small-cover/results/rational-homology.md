---
name: The second Betti number and the trace of a self-map
order: 3
status: lean
lean: TopologyByExample.PolygonCover.second_trace
---
## Statement

The vector space $H_2(X;\mathbb Q)$ has dimension two.
For every continuous map $f\colon X\to X$ the endomorphism it induces
on this vector space has trace different from $-1$.

## Proof

The [upper bound](rational-bounds.md) gives $b_2\le 2$. The
[edge loops](edge-loops.md) provide two commuting pairs with
integral crossed homomorphisms satisfying the
[trace criterion](../../../theorems/commuting-pairs-trace.md),
which gives both conclusions. $\blacksquare$
