/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Theorems.ArcConnectedness

/-!
# Charts on the double cofinite-point extension

There are two open copies of the one-point extension. Their intersection
is the original space, so the overlap remembers all its path components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CofinitePoint.Double

variable {X : Type*} [TopologicalSpace X]

local notation "E" => CofinitePoint

/-- Include the patch containing the outer point and omitting the inner one. -/
def outer : E X → E (E X)
  | point => point
  | base x => base (base x)

/-- Deleting the inner point also recovers a copy of the single extension. -/
theorem outer_openEmbedding : IsOpenEmbedding (outer : E X → E (E X)) := by
  have hi : Function.Injective (outer : E X → E (E X)) := by
    rintro (_ | x) (_ | y) h
    · rfl
    · cases h
    · cases h
    exact congrArg base (base_injective (base_injective h))
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun U hu ↦
    ⟨hu.1.1, fun hp ↦ (hu.2 hp).preimage hi.injOn⟩) hi fun U hu ↦ ⟨?_, ?_⟩
  · have he : base ⁻¹' (outer '' U) = base '' (base ⁻¹' U) := by
      ext y
      constructor
      · rintro ⟨_ | x, hx, e⟩
        · cases e
        exact ⟨x, hx, base_injective e⟩
      rintro ⟨x, hx, rfl⟩
      exact ⟨base x, hx, rfl⟩
    rw [he]
    exact openEmbedding.isOpenMap _ hu.1
  · rintro ⟨_ | x, hx, e⟩
    · refine (((hu.2 hx).image outer).insert (base point)).subset ?_
      rintro (_ | _ | x) hy
      · exact (hy ⟨point, hx, rfl⟩).elim
      · exact mem_insert _ _
      exact mem_insert_of_mem _ ⟨base x, fun h ↦ hy ⟨base x, h, rfl⟩, rfl⟩
    cases e

omit [TopologicalSpace X] in
/-- The two patches cover the double extension. -/
theorem patches_cover :
    range (base : E X → E (E X)) ∪ range outer = univ := by
  apply eq_univ_of_forall
  rintro (_ | x)
  · exact Or.inr ⟨point, rfl⟩
  exact Or.inl ⟨x, rfl⟩

omit [TopologicalSpace X] in
/-- Their overlap consists of exactly the original points. -/
theorem patches_inter :
    range (base : E X → E (E X)) ∩ range outer = range (fun x : X ↦ base (base x)) := by
  ext y
  constructor
  · rintro ⟨⟨z, rfl⟩, _ | x, e⟩
    · cases e
    exact ⟨x, e⟩
  rintro ⟨x, rfl⟩
  exact ⟨⟨base x, rfl⟩, ⟨base x, rfl⟩⟩

/-- An infinite set of path components stays infinite on the overlap. -/
theorem infinite_overlap [Infinite (ZerothHomotopy X)] :
    Infinite (ZerothHomotopy (range (base : E X → E (E X)) ∩ range outer : Set (E (E X)))) := by
  rw [patches_inter]
  let e := (openEmbedding.comp (openEmbedding (X := X))).isEmbedding.toHomeomorph
  let f := ZerothHomotopy.lift (ZerothHomotopy.mk ∘ e.symm)
    fun _ _ p ↦ ZerothHomotopy.sound (p.map e.symm.continuous)
  apply Infinite.of_surjective f
  intro z
  obtain ⟨x, rfl⟩ := ZerothHomotopy.mk_surjective z
  refine ⟨ZerothHomotopy.mk (e x), ?_⟩
  exact congrArg ZerothHomotopy.mk (e.symm_apply_apply x)

/-- Local injective path connectedness of the single extension suffices for the double. -/
theorem locally_of_single [LocallyInjectivelyPathConnectedSpace (E X)] :
    LocallyInjectivelyPathConnectedSpace (E (E X)) := by
  constructor
  intro z U hu hz
  obtain ⟨f, hf, x, rfl⟩ : ∃ f : E X → E (E X), IsOpenEmbedding f ∧ ∃ x, f x = z := by
    cases z with
    | point => exact ⟨outer, outer_openEmbedding, point, rfl⟩
    | base x => exact ⟨base, openEmbedding, x, rfl⟩
  obtain ⟨W, hw, hx, hs, hi⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x _
    (hu.preimage hf.continuous) hz
  exact ⟨f '' W, hf.isOpenMap _ hw, mem_image_of_mem f hx, image_subset_iff.mpr hs,
    (Homeomorph.injectivelyPathConnectedSpace_iff (hf.isEmbedding.homeomorphImage W)).mp hi⟩

end TopologyByExample.CofinitePoint.Double
