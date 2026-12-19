---
name: Local finiteness and countability of the cells
status: lean
lean: TopologyByExample.AttachedRay.cells
---
## Statement

In every CW structure on $R(B)$ the open cells form a countable locally finite family.

## Proof

A compact set in a CW-complex meets only finitely many open cells.
Indeed, choosing one point from each cell met would otherwise give
an infinite closed discrete subspace of the compact set. Every subset
of the chosen points is closed since each closed cell meets only finitely
many open cells and the topology is weak.

The parts of height at most $n$, for positive integers $n$, are compact
by [closedness in the product](../values/locally-compact.md).
Their interiors cover $R(B)$, giving both conclusions. $\blacksquare$
