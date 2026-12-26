---
name: Placing the gap in a single row
order: 17
status: lean
lean: TopologyByExample.ColumnGap.bounded_groundRow
---
## Statement

Writing each natural point $n$ of an arbitrary
[two-sided gap](../../two-sided-gaps/index.md) as $(n,0)$ gives a gap
on the array with finite column sections and a common cutoff.

## Proof

The injection $n\mapsto(n,0)$ preserves disjointness and strict increase
modulo finite sets. Any almost separator on the array would pull back to
an almost separator of the original gap. Each layer meets each column
in at most one point, and the constant function $1$ is a common cutoff.
$\blacksquare$
