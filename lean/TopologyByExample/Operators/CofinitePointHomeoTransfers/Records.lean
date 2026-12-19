/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.CofinitePointHomeoTransfers

/-!
# Catalogue forms of the transfers for cofinite-point extensions

Each theorem here states one transfer record for the cofinite-point extension `E(X)`, with the
hypotheses "`X` is Hausdorff, has no isolated point and is infinite" written as the record's
literals, in exactly the shape in which the catalogue verifier states a multi-clause transfer
record.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.HomeoGroups

open TopologicalSpace

universe u

/-- The case split behind every record: either `X` has an isolated point, or it is finite, or it is
a nonempty space without isolated points. -/
theorem cofinite_cases {X : Type u} [TopologicalSpace X] {P : Prop}
    (h : Nonempty X → ¬HasIsolatedPoint X → P) : HasIsolatedPoint X ∨ Finite X ∨ P := by
  by_cases hi : HasIsolatedPoint X
  · exact Or.inl hi
  by_cases hf : Finite X
  · exact Or.inr (Or.inl hf)
  have : Infinite X := not_finite_iff_infinite.1 hf
  exact Or.inr (Or.inr (h inferInstance hi))

/-- The case split for a record with no positive literal on the extension. -/
theorem cofinite_cases' {X : Type u} [TopologicalSpace X]
    (h : Nonempty X → ¬HasIsolatedPoint X → False) : HasIsolatedPoint X ∨ Finite X :=
  (cofinite_cases h).imp_right fun h' ↦ h'.elim id False.elim

/-- Catalogue form of the transfer `cofinite-point-homeo-rigid`. -/
theorem cofinitePoint_rigid {X : Type u} [TopologicalSpace X] :
    (T2Space X → RigidSpace X → (HasIsolatedPoint X ∨ Finite X ∨ RigidSpace (CofinitePoint X))) ∧
    (RigidSpace (CofinitePoint X) → RigidSpace X) :=
  ⟨
  fun _ h ↦ cofinite_cases fun _ hX ↦ (CofinitePoint.rigidSpace_iff hX).2 h,
  fun h ↦ CofinitePoint.rigidSpace_of_extension (hE := h)⟩

/-- Catalogue form of the transfer `cofinite-point-homeo-finite-homeomorphism-group`. -/
theorem cofinitePoint_finite_homeomorphism_group {X : Type u} [TopologicalSpace X] :
    (T2Space X → FiniteHomeomorphismGroup X → (HasIsolatedPoint X ∨ Finite X ∨
      FiniteHomeomorphismGroup (CofinitePoint X))) ∧
    (FiniteHomeomorphismGroup (CofinitePoint X) → FiniteHomeomorphismGroup X) :=
  ⟨
  fun _ h ↦ cofinite_cases fun _ hX ↦ (CofinitePoint.finiteHomeomorphismGroup_iff hX).2 h,
  fun h ↦ CofinitePoint.finiteHomeomorphismGroup_of_extension (hE := h)⟩

/-- Catalogue form of the transfer `cofinite-point-homeo-countable-homeomorphism-group`. -/
theorem cofinitePoint_countable_homeomorphism_group {X : Type u} [TopologicalSpace X] :
    (T2Space X → CountableHomeomorphismGroup X → (HasIsolatedPoint X ∨ Finite X ∨
      CountableHomeomorphismGroup (CofinitePoint X))) ∧
    (CountableHomeomorphismGroup (CofinitePoint X) → CountableHomeomorphismGroup X) :=
  ⟨
  fun _ h ↦ cofinite_cases fun _ hX ↦ (CofinitePoint.countableHomeomorphismGroup_iff hX).2 h,
  fun h ↦ CofinitePoint.countableHomeomorphismGroup_of_extension (hE := h)⟩

/-- Catalogue form of the transfer `cofinite-point-homeo-abelian-homeomorphism-group`. -/
theorem cofinitePoint_abelian_homeomorphism_group {X : Type u} [TopologicalSpace X] :
    (T2Space X → AbelianHomeomorphismGroup X → (HasIsolatedPoint X ∨ Finite X ∨
      AbelianHomeomorphismGroup (CofinitePoint X))) ∧
    (AbelianHomeomorphismGroup (CofinitePoint X) → AbelianHomeomorphismGroup X) :=
  ⟨
  fun _ h ↦ cofinite_cases fun _ hX ↦ (CofinitePoint.abelianHomeomorphismGroup_iff hX).2 h,
  fun h ↦ CofinitePoint.abelianHomeomorphismGroup_of_extension (hE := h)⟩

/-- Catalogue form of the transfer `cofinite-point-homeo-torsion-homeomorphism-group`. -/
theorem cofinitePoint_torsion_homeomorphism_group {X : Type u} [TopologicalSpace X] :
    (T2Space X → TorsionHomeomorphismGroup X → (HasIsolatedPoint X ∨ Finite X ∨
      TorsionHomeomorphismGroup (CofinitePoint X))) ∧
    (TorsionHomeomorphismGroup (CofinitePoint X) → TorsionHomeomorphismGroup X) :=
  ⟨
  fun _ h ↦ cofinite_cases fun _ hX ↦ (CofinitePoint.torsionHomeomorphismGroup_iff hX).2 h,
  fun h ↦ CofinitePoint.torsionHomeomorphismGroup_of_extension (hE := h)⟩

/-- Catalogue form of the transfer `cofinite-point-homeo-finitely-many-orbits`. -/
theorem cofinitePoint_finitely_many_orbits {X : Type u} [TopologicalSpace X] :
    (T2Space X → FinitelyManyOrbitsSpace X → (HasIsolatedPoint X ∨ Finite X ∨
      FinitelyManyOrbitsSpace (CofinitePoint X))) ∧
    (T2Space X → FinitelyManyOrbitsSpace (CofinitePoint X) → (HasIsolatedPoint X ∨ Finite X ∨
      FinitelyManyOrbitsSpace X)) :=
  ⟨
  fun _ h ↦ cofinite_cases fun _ hX ↦ (CofinitePoint.finitelyManyOrbitsSpace_iff hX).2 h,
  fun _ h ↦ cofinite_cases fun _ hX ↦ (CofinitePoint.finitelyManyOrbitsSpace_iff hX).1 h⟩

/-- Catalogue form of the transfer `cofinite-point-homeo-homeomorphism-fixed-point-property`. -/
theorem cofinitePoint_homeomorphism_fixed_point_property {X : Type u} [TopologicalSpace X] :
    (T2Space X → (HasIsolatedPoint X ∨ Finite X ∨ HomeomorphismFixedPointProperty (CofinitePoint
      X))) :=
  fun _ ↦ cofinite_cases fun _ hX ↦ CofinitePoint.homeomorphismFixedPointProperty hX

/-- Catalogue form of the transfer `cofinite-point-homeo-not-open-orbits`. -/
theorem cofinitePoint_not_open_orbits {X : Type u} [TopologicalSpace X] :
    (T2Space X → OpenOrbitsSpace (CofinitePoint X) → (HasIsolatedPoint X ∨ Finite X)) :=
  fun _ h ↦ cofinite_cases' fun _ hX ↦ CofinitePoint.not_openOrbitsSpace hX h

/-- Catalogue form of the transfer `cofinite-point-homeo-not-strongly-locally-homogeneous`. -/
theorem cofinitePoint_not_strongly_locally_homogeneous {X : Type u} [TopologicalSpace X] :
    (T2Space X → StronglyLocallyHomogeneousSpace (CofinitePoint X) → (HasIsolatedPoint X ∨ Finite
      X)) :=
  fun _ h ↦ cofinite_cases' fun _ hX ↦ CofinitePoint.not_stronglyLocallyHomogeneousSpace hX h

/-- Catalogue form of the transfer `cofinite-point-homeo-not-homogeneous`. -/
theorem cofinitePoint_not_homogeneous {X : Type u} [TopologicalSpace X] :
    (T2Space X → HomogeneousSpace (CofinitePoint X) → (HasIsolatedPoint X ∨ Finite X)) :=
  fun _ h ↦ cofinite_cases' fun _ hX ↦ CofinitePoint.not_homogeneousSpace hX h

/-- Catalogue form of the transfer `cofinite-point-homeo-not-bihomogeneous`. -/
theorem cofinitePoint_not_bihomogeneous {X : Type u} [TopologicalSpace X] :
    (T2Space X → BihomogeneousSpace (CofinitePoint X) → (HasIsolatedPoint X ∨ Finite X)) :=
  fun _ h ↦ cofinite_cases' fun _ hX ↦ CofinitePoint.not_bihomogeneousSpace hX h

/-- Catalogue form of the transfer `cofinite-point-homeo-not-strongly-2-homogeneous`. -/
theorem cofinitePoint_not_strongly_2_homogeneous {X : Type u} [TopologicalSpace X] :
    (T2Space X → StronglyTwoHomogeneousSpace (CofinitePoint X) → (HasIsolatedPoint X ∨ Finite X)) :=
  fun _ h ↦ cofinite_cases' fun _ hX ↦ CofinitePoint.not_stronglyTwoHomogeneousSpace hX h

/-- Catalogue form of the transfer `cofinite-point-homeo-not-uniquely-homogeneous`. -/
theorem cofinitePoint_not_uniquely_homogeneous {X : Type u} [TopologicalSpace X] :
    (T2Space X → UniquelyHomogeneousSpace (CofinitePoint X) → (HasIsolatedPoint X ∨ Finite X)) :=
  fun _ h ↦ cofinite_cases' fun _ hX ↦ CofinitePoint.not_uniquelyHomogeneousSpace hX h

/-- Catalogue form of the transfer `cofinite-point-homeo-not-topological-group`. -/
theorem cofinitePoint_not_topological_group {X : Type u} [TopologicalSpace X] :
    (T2Space X → AdmitsTopologicalGroupStructure (CofinitePoint X) → (HasIsolatedPoint X ∨ Finite
      X)) :=
  fun _ h ↦ cofinite_cases' fun _ hX ↦ CofinitePoint.not_admitsTopologicalGroupStructure hX h

/-- Catalogue form of the transfer `cofinite-point-homeo-countable-dense-homogeneous`. -/
theorem cofinitePoint_countable_dense_homogeneous {X : Type u} [TopologicalSpace X] :
    (T2Space X → SeparableSpace X → CountableDenseHomogeneousSpace (CofinitePoint X) →
      (HasIsolatedPoint X ∨ Finite X)) ∧
    ((SeparableSpace X ∨ CountableDenseHomogeneousSpace (CofinitePoint X))) :=
  ⟨
  fun _ _ h ↦ cofinite_cases' fun _ hX ↦ CofinitePoint.not_countableDenseHomogeneousSpace hX h,
  (em _).imp_right CofinitePoint.countableDenseHomogeneousSpace_of_not_separable⟩

/-- Catalogue form of the transfer `cofinite-point-homeo-compact-open-homeo-group`. -/
theorem cofinitePoint_compact_open_homeo_group {X : Type u} [TopologicalSpace X] :
    (T2Space X → CompactOpenHomeoGroup X → (HasIsolatedPoint X ∨ Finite X ∨ CompactOpenHomeoGroup
      (CofinitePoint X))) :=
  fun _ h ↦ cofinite_cases fun _ hX ↦ CofinitePoint.compactOpenHomeoGroup hX (hC := h)

end TopologyByExample.HomeoGroups
