---
name: Homotopy groups of ray spaces over Alexandrov spaces
kind: transfer
operator: ray-resolution
clauses:
  - [~arg1.t0, ~arg1.alexandrov, ~arg1.simply-connected, result.simply-connected]
  - [~arg1.t0, ~arg1.alexandrov, ~result.simply-connected, arg1.simply-connected]
  - [~arg1.t0, ~arg1.alexandrov, ~arg1.aspherical, result.aspherical]
  - [~arg1.t0, ~arg1.alexandrov, ~result.aspherical, arg1.aspherical]
  - [~arg1.t0, ~arg1.alexandrov, ~arg1.weakly-contractible, result.weakly-contractible]
  - [~arg1.t0, ~arg1.alexandrov, ~result.weakly-contractible, arg1.weakly-contractible]
status: lean
lean: TopologyByExample.RaySpace.agreement
lean_proof: >-
  ⟨fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).simple.mpr,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).simple.mp,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).aspherical.mpr,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).aspherical.mp,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).weak.mpr,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).weak.mp⟩
---
## Statement

Let $X$ be [Alexandrov](../properties/alexandrov.md) and
[$T_0$](../properties/t0.md). Then $X$ and its
[ray space](../operators/ray-resolution.md) $R(X)$ agree on
[simple connectivity](../properties/simply-connected.md),
[asphericity](../properties/aspherical.md) and
[weak contractibility](../properties/weakly-contractible.md).

## Proof

*From $X$ to $R(X)$.* The [relative lifting theorem](ray-space-lifting.md)
gives [isomorphisms on homotopy groups](relative-metrizable-lifting-homotopy.md)
at each point of $R(X)$ and its image. Thus triviality of any
positive homotopy group passes to every lifted basepoint.
Nonemptiness and [path connectedness](ray-space-connectedness.md)
also pass to the ray space, giving the claims about simple
connectivity and asphericity.

*From $R(X)$ to $X$.* Every basepoint in $X$ has a lift at height
one, so the same isomorphisms give triviality in the reverse
direction. Again nonemptiness and path connectedness pass to $X$.

In both directions weak contractibility follows from the
equivalence with [simple connectivity](weakly-contractible-implies-simply-connected.md)
and [asphericity](weakly-contractible-implies-aspherical.md)
[together](simply-connected-aspherical-implies-weakly-contractible.md).
$\blacksquare$
