---
name: Compact sets lie in finitely many lines
order: 3
status: lean
lean: TopologyByExample.CofiniteCross.compact_iff
references:
  - source: karlova-mykhaylyuk-2016-cross
    locator: '§2, especially Proposition 2.4'
---
## Statement

A subset of $G(A,B)$ is compact if and only if it is contained in the
union of finitely many rows and finitely many columns.

## Proof

*Finitely many lines give compactness.*
Every subset of a coordinate line is compact, since it is
the continuous image of a [compact subset of a cofinite space](../../cofinite-topology/results/every-subset-compact.md).
A subset of finitely many lines is the finite union of its intersections
with them.

*A compact set lies in finitely many lines.*
If no finite collection of lines suffices, choose points one after
another outside all the lines used so far. They form an infinite
[closed discrete set](matching.md), which is impossible in a compact
space. $\blacksquare$
