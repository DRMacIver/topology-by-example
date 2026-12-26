---
name: Singular homology of ray spaces over Alexandrov spaces
kind: transfer
operator: ray-resolution
clauses:
  - [~arg1.t0, ~arg1.alexandrov, ~arg1.acyclic, result.acyclic]
  - [~arg1.t0, ~arg1.alexandrov, ~result.acyclic, arg1.acyclic]
  - [~arg1.t0, ~arg1.alexandrov, ~arg1.rationally-acyclic, result.rationally-acyclic]
  - [~arg1.t0, ~arg1.alexandrov, ~result.rationally-acyclic, arg1.rationally-acyclic]
  - [~arg1.t0, ~arg1.alexandrov, ~arg1.trivial-first-homology, result.trivial-first-homology]
  - [~arg1.t0, ~arg1.alexandrov, ~result.trivial-first-homology, arg1.trivial-first-homology]
  - [~arg1.t0, ~arg1.alexandrov, ~arg1.torsion-free-homology, result.torsion-free-homology]
  - [~arg1.t0, ~arg1.alexandrov, ~result.torsion-free-homology, arg1.torsion-free-homology]
  - [~arg1.t0, ~arg1.alexandrov, ~arg1.finitely-generated-homology, result.finitely-generated-homology]
  - [~arg1.t0, ~arg1.alexandrov, ~result.finitely-generated-homology, arg1.finitely-generated-homology]
  - [~arg1.t0, ~arg1.alexandrov, ~arg1.euler-characteristic-zero, result.euler-characteristic-zero]
  - [~arg1.t0, ~arg1.alexandrov, ~result.euler-characteristic-zero, arg1.euler-characteristic-zero]
status: lean
lean: TopologyByExample.RaySpace.agreement
lean_proof: >-
  ⟨fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).acyclic.mpr,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).acyclic.mp,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).rational.mpr,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).rational.mp,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).first.mpr,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).first.mp,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).torsionFreeHomology.mpr,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).torsionFreeHomology.mp,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).fgHomology.mpr,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).fgHomology.mp,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).euler.mpr,
  fun _ _ ↦ (TopologyByExample.RaySpace.agreement (X := X)).euler.mp⟩
---
## Statement

Let $X$ be [Alexandrov](../properties/alexandrov.md) and
[$T_0$](../properties/t0.md). Each of the following properties
holds for $X$ if and only if it holds for the
[ray space](../operators/ray-resolution.md) $R(X)$.

* [Integral acyclicity](../properties/acyclic.md)
* [Rational acyclicity](../properties/rationally-acyclic.md)
* [Trivial first integral homology](../properties/trivial-first-homology.md)
* [Torsion-free integral homology](../properties/torsion-free-homology.md)
* [Finitely generated total homology](../properties/finitely-generated-homology.md)
* [Vanishing Euler characteristic](../properties/euler-characteristic-zero.md)

## Proof

*From $X$ to $R(X)$.* The ray projection is surjective and has
the [relative lifting property](ray-space-lifting.md). It therefore
[induces isomorphisms on singular homology](relative-metrizable-lifting-homology.md)
in every degree, in particular with integral and rational coefficients.
The groups on $R(X)$ have the same vanishing, torsion and finite
generation properties as those on $X$. The rational dimensions
agree in every degree, preserving both the finiteness conditions
and the alternating sum for Euler characteristic. Nonemptiness
and [path connectedness](ray-space-connectedness.md) agree as well,
as required for acyclicity.

*From $R(X)$ to $X$.* The inverses of the same isomorphisms
give all the group properties and dimension equalities in the
other direction. Nonemptiness and path connectedness again pass
under the projection. $\blacksquare$
