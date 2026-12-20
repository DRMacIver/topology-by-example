---
name: The real projective plane retains order-two torsion after coarsening
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [compact, unique-sequential-limits, dim-at-most-one, sequential, weak-hausdorff, finite-fundamental-group, torsion-free-homology]
status: lean
lean: TopologyByExample.CocountableAt.projectivePlane
---
## Statement

The [cocountable coarsening](../operators/cocountable-coarsening.md)
of the [real projective plane](../spaces/real-projective-plane/index.md)
at any point is compact of [dimension at most one](../properties/dim-at-most-one.md)
with [unique sequential limits](../properties/unique-sequential-limits.md).
It is neither [sequential](../properties/sequential.md) nor [weak Hausdorff](../properties/weak-hausdorff.md). Its fundamental group
at every point and its first integral singular homology group
are both cyclic of order two.

## Proof

The ordinary projective plane is a nontrivial connected compact
metrizable space. The coarser topology retains compactness and
[sequences with their limits](cocountable-coarsening-sequential-input.md).
Apply the [dimension bound](cocountable-coarsening-regular-dimension.md)
and the [failure of weak Hausdorffness and sequentiality](cocountable-coarsening-weak-hausdorff-failure.md).

The original projective plane has universal cover $S^2$, by identifying
antipodes. Indeed the two open hemispheres cut out by a plane
through the origin each map homeomorphically onto the same open
set, and the sphere is simply connected. At any point the
fundamental group thus has order two. Its abelianisation gives
first integral homology, also cyclic of order two.
The [fundamental group](sequential-equivalence-homotopy-groups.md)
and [homology](sequential-equivalence-singular-homology.md)
are preserved by agreement of sequences. $\blacksquare$
