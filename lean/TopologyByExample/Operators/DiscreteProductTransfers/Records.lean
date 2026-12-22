/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.DiscreteProductTransfers

/-!
# Catalogue forms of the transfers for products with a discrete factor

Each theorem here states one transfer record for the product `X × Y` of a discrete space `X` and a
connected space `Y`, in exactly the shape in which the catalogue verifier states a multi-clause
transfer record.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.HomeoGroups

universe u

/-- The case split behind the records: either a factor is a subsingleton, or both are
nontrivial. -/
theorem copies_cases {X Y : Type u} {P : Prop} (h : Nontrivial X → Nontrivial Y → P) :
    Subsingleton X ∨ Subsingleton Y ∨ P := by
  rcases subsingleton_or_nontrivial X with hX | hX
  · exact Or.inl hX
  rcases subsingleton_or_nontrivial Y with hY | hY
  · exact Or.inr (Or.inl hY)
  exact Or.inr (Or.inr (h hX hY))

/-- The case split for a record with no positive literal on the product. -/
theorem copies_cases' {X Y : Type u} (h : Nontrivial X → Nontrivial Y → False) :
    Subsingleton X ∨ Subsingleton Y :=
  (copies_cases h).imp_right fun h' ↦ h'.elim id False.elim

/-- Catalogue form of the transfer `product-discrete-infinite-factor`. -/
theorem prodDiscrete_infinite_factor {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    (DiscreteTopology X → CountableHomeomorphismGroup (X × Y) → Finite X) ∧
    (DiscreteTopology X → TorsionHomeomorphismGroup (X × Y) → Finite X) :=
  ⟨fun _ h ↦ (finite_or_infinite X).resolve_right fun _ ↦ Copies.not_countableHomeomorphismGroup h,
  fun _ h ↦ (finite_or_infinite X).resolve_right fun _ ↦ Copies.not_torsionHomeomorphismGroup h⟩

/-- Catalogue form of the transfer `product-discrete-abelian-homeomorphism-group-reflects`. -/
theorem prodDiscrete_abelian_homeomorphism_group_reflects {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    (DiscreteTopology X → AbelianHomeomorphismGroup (X × Y) → (Subsingleton X ∨ RigidSpace Y)) ∧
    (DiscreteTopology X → AbelianHomeomorphismGroup (X × Y) → 3 ≤ Cardinal.mk X → False) :=
  ⟨fun _ h ↦ (subsingleton_or_nontrivial X).imp_right fun (_ : Nontrivial X) ↦
    Copies.rigidSpace_of_abelian (hZ := h),
  fun _ h ↦ Copies.not_three_le_of_abelian (hZ := h)⟩

/-- Catalogue form of the transfer `product-discrete-abelian-homeomorphism-group`. -/
theorem prodDiscrete_abelian_homeomorphism_group {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] :
    (DiscreteTopology X → PreconnectedSpace Y → RigidSpace Y → (Subsingleton X ∨ Subsingleton Y ∨
      3 ≤ Cardinal.mk X ∨ AbelianHomeomorphismGroup (X × Y))) :=
  fun _ _ _ ↦ copies_cases fun _ _ ↦ (em _).imp_right fun h3 ↦ Copies.abelianHomeomorphismGroup h3

/-- Catalogue form of the transfer `product-discrete-homogeneous-reflects`. -/
theorem prodDiscrete_homogeneous_reflects {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] :
    (DiscreteTopology X → PreconnectedSpace Y → HomogeneousSpace (X × Y) → (Subsingleton X ∨
      Subsingleton Y ∨ HomogeneousSpace Y)) :=
  fun _ _ h ↦ copies_cases fun _ _ ↦ Copies.homogeneousSpace_of_prod (D := X) (hZ := h)

/-- Catalogue form of the transfer `product-discrete-bihomogeneous-reflects`. -/
theorem prodDiscrete_bihomogeneous_reflects {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] :
    (DiscreteTopology X → PreconnectedSpace Y → BihomogeneousSpace (X × Y) → (Subsingleton X ∨
      Subsingleton Y ∨ BihomogeneousSpace Y)) :=
  fun _ _ h ↦ copies_cases fun _ _ ↦ Copies.bihomogeneousSpace_of_prod (D := X) (hZ := h)

/-- Catalogue form of the transfer `product-discrete-finitely-many-orbits-reflects`. -/
theorem prodDiscrete_finitely_many_orbits_reflects {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] :
    (DiscreteTopology X → PreconnectedSpace Y → FinitelyManyOrbitsSpace (X × Y) → (Subsingleton X ∨
      Subsingleton Y ∨ FinitelyManyOrbitsSpace Y)) :=
  fun _ _ h ↦ copies_cases fun _ _ ↦ Copies.finitelyManyOrbitsSpace_of_prod (D := X) (hZ := h)

/-- Catalogue form of the transfer `product-discrete-open-orbits-reflects`. -/
theorem prodDiscrete_open_orbits_reflects {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] :
    (DiscreteTopology X → PreconnectedSpace Y → OpenOrbitsSpace (X × Y) → (Subsingleton X ∨
      Subsingleton Y ∨ OpenOrbitsSpace Y)) :=
  fun _ _ h ↦ copies_cases fun _ _ ↦ Copies.openOrbitsSpace_of_prod (D := X) (hZ := h)

/-- Catalogue form of the transfer `product-discrete-strongly-locally-homogeneous-reflects`. -/
theorem prodDiscrete_strongly_locally_homogeneous_reflects {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] :
    (DiscreteTopology X → PreconnectedSpace Y → StronglyLocallyHomogeneousSpace (X × Y) →
      (Subsingleton X ∨ Subsingleton Y ∨ StronglyLocallyHomogeneousSpace Y)) :=
  fun _ _ h ↦ copies_cases fun _ _ ↦ Copies.stronglyLocallyHomogeneousSpace_of_prod (D := X) (hZ :=
    h)

/-- Catalogue form of the transfer `product-discrete-not-strongly-2-homogeneous`. -/
theorem prodDiscrete_not_strongly_2_homogeneous {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] :
    (DiscreteTopology X → PreconnectedSpace Y → StronglyTwoHomogeneousSpace (X × Y) → (Subsingleton
      X ∨ Subsingleton Y)) :=
  fun _ _ h ↦ copies_cases' fun _ _ ↦ Copies.not_stronglyTwoHomogeneousSpace h

/-- Catalogue form of the transfer `product-discrete-not-uniquely-homogeneous`. -/
theorem prodDiscrete_not_uniquely_homogeneous {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] :
    (DiscreteTopology X → PreconnectedSpace Y → UniquelyHomogeneousSpace (X × Y) → (Subsingleton X ∨
      Subsingleton Y)) :=
  fun _ _ h ↦ copies_cases' fun _ _ ↦ Copies.not_uniquelyHomogeneousSpace h

/-- The transfer for the compact-open topology without a lower bound on the size of either factor:
the argument for copies of a connected space needs that space only to be nonempty. -/
theorem prodDiscrete_compactOpenHomeoGroup {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [DiscreteTopology X] [PreconnectedSpace Y] [CompactOpenHomeoGroup Y] :
    CompactOpenHomeoGroup (X × Y) := by
  rcases isEmpty_or_nonempty Y with hY | hY
  · exact compact_t2_compactOpenHomeoGroup
  · exact Copies.compactOpenHomeoGroup

end TopologyByExample.HomeoGroups
