---
name: Rationally acyclic homogeneous aspherical complexes
origin: here
status: solved-here
settled_by: A four-dimensional small cover obtained by subdividing an edge in the join of two pentagons has all the required properties.
literature_search: We checked the examples and questions collected here without making a systematic search of the literature on aspherical manifolds.
lean:
  - declaration: TopologyByExample.CubeManifold.small_aspherical
    statement: The rationally acyclic small cover is aspherical.
  - declaration: TopologyByExample.CubeManifold.small_rational
    statement: The small cover has trivial rational homology in positive degrees.
  - declaration: TopologyByExample.CubeManifold.small_homogeneous
    statement: The small cover is homogeneous.
studies: [compact-connected-cw-complexes]
properties: [homogeneous, aspherical, rationally-acyclic, subsingleton]
combinations: [[homogeneous, aspherical, rationally-acyclic, ~subsingleton]]
notes: [notes/cw-complexes/remaining-profiles.md]
---
## Statement

Does there exist a [compact connected CW-complex](../slices/compact-connected-cw-complexes.md)
with at least two points that is [homogeneous](../properties/homogeneous.md),
[aspherical](../properties/aspherical.md) and
[rationally acyclic](../properties/rationally-acyclic.md)?

## Answer

Yes. The [rationally acyclic small cover](../spaces/rationally-acyclic-small-cover/index.md)
is a [compact](../spaces/rationally-acyclic-small-cover/compact.md)
[connected](../spaces/rationally-acyclic-small-cover/connected.md)
[CW-complex](../spaces/rationally-acyclic-small-cover/cw-complex.md)
with [at least two points](../spaces/rationally-acyclic-small-cover/subsingleton.md).
It is a [manifold](../spaces/rationally-acyclic-small-cover/topological-manifold.md),
hence [homogeneous](../spaces/rationally-acyclic-small-cover/homogeneous.md).

Two features of the defining graph do different jobs. Its cliques give
[asphericity](../spaces/rationally-acyclic-small-cover/aspherical.md).
To compute [rational homology](../spaces/rationally-acyclic-small-cover/rationally-acyclic.md),
split the invariant part of the homology of the covering space into
sixteen character spaces. Each is computed on an induced subgraph
that reduces by vertex deletions to at most one vertex. A point and an
interval both have zero homology in positive degrees.

## Restrictions on any example

Homogeneity would make the complex a
[manifold without boundary](../theorems/cw-compact-homogeneous-implies-manifold.md).
Its [first integral homology would be nonzero](../theorems/compact-manifold-trivial-first-homology-not-rationally-acyclic.md).
The [real projective plane](../spaces/real-projective-plane/index.md)
has these features, but its fundamental group has an
[element of order two](../spaces/real-projective-plane/torsion-free-fundamental-group.md).
For an aspherical example the
[fundamental group must be torsion-free](../theorems/cw-compact-connected-aspherical-implies-torsion-free-pi1.md).

Rational acyclicity would also force
[every continuous self-map to have a fixed point](../theorems/cw-compact-rationally-acyclic-implies-fixed-point-property.md).
