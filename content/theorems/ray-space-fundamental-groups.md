---
name: Fundamental groups of ray spaces over Alexandrov spaces
kind: transfer
operator: ray-resolution
clauses:
  - [~arg1.t0, ~arg1.alexandrov, ~arg1.abelian-fundamental-group, result.abelian-fundamental-group]
  - [~arg1.t0, ~arg1.alexandrov, ~result.abelian-fundamental-group, arg1.abelian-fundamental-group]
  - [~arg1.t0, ~arg1.alexandrov, ~arg1.finite-fundamental-group, result.finite-fundamental-group]
  - [~arg1.t0, ~arg1.alexandrov, ~result.finite-fundamental-group, arg1.finite-fundamental-group]
  - [~arg1.t0, ~arg1.alexandrov, ~arg1.torsion-free-fundamental-group, result.torsion-free-fundamental-group]
  - [~arg1.t0, ~arg1.alexandrov, ~result.torsion-free-fundamental-group, arg1.torsion-free-fundamental-group]
  - [~arg1.t0, ~arg1.alexandrov, ~arg1.finitely-generated-fundamental-group, result.finitely-generated-fundamental-group]
  - [~arg1.t0, ~arg1.alexandrov, ~result.finitely-generated-fundamental-group, arg1.finitely-generated-fundamental-group]
status: lean
lean: TopologyByExample.RaySpace.agreement
lean_proof: >-
  ⟨fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).abelian.mpr,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).abelian.mp,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).finite.mpr,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).finite.mp,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).torsionFree.mpr,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).torsionFree.mp,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).fg.mpr,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).fg.mp⟩
---
## Statement

Let $X$ be [Alexandrov](../properties/alexandrov.md) and
[$T_0$](../properties/t0.md). The following properties of all
[fundamental groups](../glossary/fundamental-group.md) hold for
$X$ if and only if they hold for its [ray space](../operators/ray-resolution.md),
each property considered separately.

* [Commutativity](../properties/abelian-fundamental-group.md)
* [Finiteness](../properties/finite-fundamental-group.md)
* [Torsion-freeness](../properties/torsion-free-fundamental-group.md)
* [Finite generation](../properties/finitely-generated-fundamental-group.md)

## Proof

*From $X$ to the ray space.* The projection
[lifts maps relative to closed subsets](ray-space-lifting.md),
so it [induces an isomorphism](relative-metrizable-lifting-homotopy.md)
between the fundamental group at any point and the group at its
image. All four properties are invariant under group isomorphism.

*From the ray space to $X$.* Each point of $X$ has a lift at
height one. Use the same isomorphism at this lift. $\blacksquare$
