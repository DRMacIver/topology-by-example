---
name: 'With a dense row of bridges the homeomorphism group injects into the set of rows'
kind: general
concerns:
  properties: [countable-homeomorphism-group]
status: lean
lean: TopologyByExample.LineBridges.Rows.injects
---
## Statement

For [rows of bridges](line-bridges-constant.md) indexed by $I$,
with at least one dense row, the homeomorphism group of the
enlarged space injects into $I$.

## Proof

Join two distinct points by an edge if they have no disjoint
neighbourhoods. The edges form the rays
$p_{i0},b_{i0},p_{i1},b_{i1},\ldots$ for $i\in I$, so the first
marks are exactly the points with a single neighbour. A
homeomorphism therefore sends the first mark of a fixed dense
row to the first mark of some row $j\in I$. Send the
homeomorphism to $j$. If two homeomorphisms give the same $j$,
following the first by the inverse of the second fixes the
original mark, so it is
[the identity](line-bridges-trivial-stabilizer.md). $\blacksquare$
