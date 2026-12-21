/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PatchCone
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Metacompactness

/-!
# Open refinements on the cone

Thicken a refinement on the base by taking preimages under the projection
away from the apex. These sets have the same multiplicity as the refinement
on the base. Retaining one more cover member at the apex thus increases
a covering dimension bound by at most one and preserves point finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.PatchCone

variable {X E : Type} [TopologicalSpace X] [TopologicalSpace E] (f : C(E, X))

/-- A finite bound on covering dimension increases by at most one. -/
theorem dimension_succ {n : ℕ} (hd : CoveringDimLe X n) :
    CoveringDimLe (Space f) (n + 1) := by
  intro m U ho hc
  obtain ⟨k, hk⟩ := mem_iUnion.mp (show apex f ∈ ⋃ i, U i by rw [hc]; trivial)
  let T (i : Fin m) := base f ⁻¹' U i
  have hto (i) : IsOpen (T i) := (ho i).preimage (continuous_base f)
  have htc : (⋃ i, T i) = univ := by
    unfold T
    rw [← preimage_iUnion, hc, preimage_univ]
  obtain ⟨W, hwo, hsub, hwc, hord⟩ := hd m T hto htc
  let V (i : Fin m) := if i = k then U i else thick f (W i)
  have hW (i) : thick f (W i) ⊆ U i := thick_subset f (ho i) (hsub i)
  refine ⟨V, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall ?_, fun p ↦ ?_⟩
  · unfold V
    split
    · exact ho i
    · exact open_thick f (hwo i)
  · unfold V
    split
    · exact subset_rfl
    · exact hW i
  · intro z
    by_cases hz : z = apex f
    · subst z
      exact mem_iUnion.mpr ⟨k, by simpa only [V, ↓reduceIte] using hk⟩
    let x := proj f ⟨z, hz⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, W i by rw [hwc]; trivial)
    have h : z ∈ thick f (W i) := ⟨hz, hi⟩
    refine mem_iUnion.mpr ⟨i, ?_⟩
    unfold V
    split
    · exact hW i h
    · exact h
  let A := {i | p ∈ thick f (W i)}
  have hA : A.ncard ≤ n + 1 := by
    by_cases hp : p ∈ side f
    · refine (ncard_le_ncard ?_).trans (hord (proj f ⟨p, hp⟩))
      rintro i ⟨_, hi⟩
      exact hi
    have ha : A = ∅ := by
      refine eq_empty_of_forall_notMem ?_
      rintro _ ⟨h, _⟩
      exact hp h
    simp [ha]
  have hle : {i | p ∈ V i} ⊆ insert k A := by
    intro i hi
    by_cases h : i = k
    · exact Or.inl h
    change p ∈ V i at hi
    rw [show V i = thick f (W i) from ite_eq_right h] at hi
    exact Or.inr hi
  exact (ncard_le_ncard hle).trans ((ncard_insert_le k A).trans (Nat.add_le_add_right hA 1))

/-- The cone on a base of covering dimension at most one is finite-dimensional. -/
theorem dimension [DimAtMostOneSpace X] : FiniteDimensionalSpace (Space f) :=
  ⟨2, dimension_succ f DimAtMostOneSpace.out⟩

private theorem finite_thickenings {V : Set (Set X)}
    (hv : ∀ x, {v : V | x ∈ v.val}.Finite) (z : Space f) :
    {v : V | z ∈ thick f v.val}.Finite := by
  by_cases hz : z ∈ side f
  · refine (hv (proj f ⟨z, hz⟩)).subset ?_
    rintro v ⟨_, h⟩
    exact h
  refine finite_empty.subset ?_
  rintro v ⟨h, _⟩
  exact (hz h).elim

/-- A point-finite refinement of the base traces extends to the cone by
thickening each member and adjoining one neighbourhood of the apex. -/
theorem countablyMetacompact [CountablyMetacompactSpace X] :
    CountablyMetacompactSpace (Space f) := by
  refine ⟨fun U hu ho hc ↦ ?_⟩
  obtain ⟨k, hk, ha⟩ := mem_sUnion.mp (show apex f ∈ ⋃₀ U by rw [hc]; trivial)
  let T := (fun u ↦ base f ⁻¹' u) '' U
  have hto : ∀ t ∈ T, IsOpen t := by
    rintro _ ⟨u, hu, rfl⟩
    exact (ho _ hu).preimage (continuous_base f)
  have htc : ⋃₀ T = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (show base f x ∈ ⋃₀ U by rw [hc]; trivial)
    exact mem_sUnion.mpr ⟨_, ⟨u, hu, rfl⟩, hx⟩
  obtain ⟨V, hVo, hVc, hVf, hVr⟩ :=
    CountablyMetacompactSpace.pointFinite_refinement T (hu.image _) hto htc
  let e (v : V) := thick f v.val
  refine ⟨insert k (range e), ?_, ?_, ?_, ?_⟩
  · rintro _ (rfl | ⟨v, rfl⟩)
    · exact ho _ hk
    · exact open_thick f (hVo _ v.property)
  · refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : z = apex f
    · exact mem_sUnion.mpr ⟨k, Or.inl rfl, hz.symm ▸ ha⟩
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp
      (show proj f ⟨z, hz⟩ ∈ ⋃₀ V by rw [hVc]; trivial)
    exact mem_sUnion.mpr ⟨_, Or.inr ⟨⟨v, hv⟩, rfl⟩, ⟨hz, hx⟩⟩
  · intro z
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (((finite_thickenings f hVf z).image e).insert k).subset
    rintro _ ⟨⟨w, hw⟩, hz, rfl⟩
    rcases hw with rfl | ⟨v, rfl⟩
    · exact Or.inl rfl
    exact Or.inr ⟨v, hz, rfl⟩
  · rintro _ (rfl | ⟨v, rfl⟩)
    · exact ⟨_, hk, subset_rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := hVr _ v.property
    exact ⟨u, hu, thick_subset f (ho _ hu) hs⟩

end TopologyByExample.PatchCone
