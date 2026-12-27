---
name: 'Ultrafilters containing the iterated cofinite filter'
order: 5
status: lean
lean: TopologyByExample.Canjar.exists_rowLarge
---
## Statement

There exists an ultrafilter containing every subset of
$\mathbb N\times\mathbb N$ that is cofinite on all but finitely many
vertical lines.

## Proof

These sets are closed under taking supersets. A finite intersection
is again cofinite on all but finitely many vertical lines, since both
the exceptional lines and the omitted points on each remaining line
form finite unions of finite sets. The empty set fails this condition,
so the resulting proper filter extends to an ultrafilter. $\blacksquare$
