---
name: 'Bounding the homeomorphism group by the number of rows'
kind: general
concerns:
  properties: [countable-homeomorphism-group, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.LineBridges.Rows.injects
---
## Statement

For [rows of bridges](line-bridges-constant.md) indexed by $I$,
with at least one dense row, the homeomorphism group of the
enlarged space injects into $I$.

## Proof

A homeomorphism sends the first mark of a fixed dense row to
the first mark of some row $j\in I$, by the
[graph of inseparable pairs](line-bridges-trivial-stabilizer.md).
Send the homeomorphism to $j$. If two homeomorphisms give
the same $j$, following the first by the inverse of the second
fixes the original mark, so is the identity. $\blacksquare$
