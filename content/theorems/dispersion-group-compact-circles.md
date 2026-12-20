---
name: Compact Hausdorff groups with countable dispersion and infinite fundamental group
kind: general
concerns:
  properties: [admits-topological-group-structure, t2, compact, has-countable-dispersion-set, finite-fundamental-group]
  spaces: [circle]
status: lean
lean: TopologyByExample.DispersionCosets.compact
---
## Statement

A [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and an [infinite fundamental group at some point](../properties/finite-fundamental-group.md)
is homeomorphic to $S^1\times D$ for a nonempty finite discrete space $D$.

## Proof

A compact Hausdorff group is [Baire](countably-compact-regular-implies-baire.md)
and nonempty, hence of [second category](baire-nonempty-implies-second-category.md).
Its path components are [circles](dispersion-group-circle-components.md),
so the space is not totally disconnected. Consequently its
[connected components are open](dispersion-group-open-components.md).
They [coincide with the path components](dispersion-group-component-equality.md).

These open circles have a finite subcover by compactness. Since they
are pairwise disjoint, there are just finitely many. Choosing a
homeomorphism with $S^1$ on each one gives the claimed product. $\blacksquare$
