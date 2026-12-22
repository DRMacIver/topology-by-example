---
name: Recognising the circle among connected groups with countable dispersion
kind: characterisation
hypotheses: [t2, admits-topological-group-structure, has-countable-dispersion-set, ~finite-fundamental-group, connected]
spaces: [circle]
status: lean
lean: TopologyByExample.DispersionCosets.circle
---
## Statement

Every [connected](../properties/connected.md)
[Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and an [infinite fundamental group at some point](../properties/finite-fundamental-group.md)
is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

The [connected and path components coincide](dispersion-group-component-equality.md).
Hence the whole group is a single path component, and each such
[component is a circle](dispersion-group-circle-components.md). $\blacksquare$

The same conclusion follows from a nontrivial fundamental group at
some point, since under these hypotheses
[finite fundamental groups are trivial](curve-no-circle-trivial-fundamental.md).
