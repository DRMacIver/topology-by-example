---
value: true
status: lean
lean: TopologyByExample.FiniteErdosStar.finiteDimensional
---
## Proof

The punctured branch is the [dyadic presentation of complete Erdős space](../complete-erdos-space/index.md). It has small
inductive dimension at most one, so it is the union of two
zero-dimensional subspaces. Cover $R$ by a finite family of
zero-dimensional subspaces as in the [proof for the label space](../rsw-two-coordinate-section/finite-dimensional.md).
Taking all products of a branch piece, a label piece and the discrete
two-point factor covers the complement of the tip by zero-dimensional
subspaces. The metric there gives the product topology since, near
each point, the distance via the tip is bounded away from zero.
Adding the singleton tip completes the cover.

To see why a finite such cover suffices, take any finite open cover.
On each zero-dimensional piece choose a disjoint clopen refinement,
grouped by members of the open cover. Extend these disjoint sets to
pairwise disjoint open neighbourhoods in the star by assigning points
to a strictly nearest set, and intersect each neighbourhood with the
corresponding original open set. Empty sets can be discarded. Taking
all the resulting families gives an open refinement in which each
point lies in at most one set per piece.
Taking the union of the sets assigned to each original cover member
gives an open shrinking without increasing this multiplicity.
