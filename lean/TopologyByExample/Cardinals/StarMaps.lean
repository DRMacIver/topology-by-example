/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StarInequalities
public import TopologyByExample.Cardinals.WeakCoverMaps
import Mathlib.Tactic.TypeStar

/-!
# Star covering bounds on images and sums

Pulling a cover back along a map gives a selection on the target
whose star contains the image. Apply this to the two inclusions
into a sum, or to a continuous surjection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace Function

namespace TopologyByExample.Cardinals

open StarCover

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem map_star {U : Set (Set Y)} {A : Set X} {B : Set Y}
    (h : A ⊆ f ⁻¹' B) (hs : star A (Set.preimage f '' U) = univ) (x : X) :
    f x ∈ star B U := by
  obtain ⟨_, ⟨v, hv, rfl⟩, hx, y, hy, hy'⟩ :=
    mem_star.mp (hs.symm ▸ mem_univ x : x ∈ star A (Set.preimage f '' U))
  exact mem_star.mpr ⟨v, hv, hx, f y, h hy, hy'⟩

/-- Select points whose star contains the range of a continuous map. -/
theorem weakExtent_on_image (hf : Continuous f) {U : Set (Set Y)}
    (ho : ∀ u ∈ U, IsOpen u) (hu : ⋃₀ U = univ) :
    ∃ A : Set Y, #A ≤ weakExtent X ∧ ∀ x, f x ∈ star A U := by
  obtain ⟨h₁, h₂⟩ := preimage_open_cover hf ho hu
  obtain ⟨A, hm, he⟩ := (weakExtent_le_iff (aleph0_le_weakExtent X)).mp le_rfl _ h₁ h₂
  exact ⟨f '' A, mk_image_le.trans hm, map_star (subset_preimage_image f A) he⟩

/-- Select a subfamily whose union has star covering the image. -/
theorem starLindelofDegree_on_image (hf : Continuous f) {U : Set (Set Y)}
    (ho : ∀ u ∈ U, IsOpen u) (hu : ⋃₀ U = univ) :
    ∃ V : Set (Set Y), #V ≤ starLindelofDegree X ∧ V ⊆ U ∧ ∀ x, f x ∈ star (⋃₀ V) U := by
  obtain ⟨h₁, h₂⟩ := preimage_open_cover hf ho hu
  obtain ⟨A, hm, ha, he⟩ := (starLindelofDegree_le_iff
    (aleph0_le_starLindelofDegree X)).mp le_rfl _ h₁ h₂
  obtain ⟨V, hv, hc, rfl⟩ := lift_subfamily ha
  rw [sUnion_image, ← preimage_sUnion] at he
  exact ⟨V, hc.trans hm, hv, map_star subset_rfl he⟩

/-- Weak extent cannot increase under a continuous surjection. -/
theorem weakExtent_le_of_continuous_surjective (hf : Continuous f) (hs : Surjective f) :
    weakExtent Y ≤ weakExtent X := by
  refine (weakExtent_le_iff (aleph0_le_weakExtent X)).mpr fun _ ho hu ↦ ?_
  obtain ⟨A, hm, he⟩ := weakExtent_on_image hf ho hu
  exact ⟨A, hm, eq_univ_of_forall (hs.forall.mpr he)⟩

/-- Continuous surjections do not increase the star-Lindelöf degree. -/
theorem starLindelofDegree_le_of_continuous_surjective (hf : Continuous f) (hs : Surjective f) :
    starLindelofDegree Y ≤ starLindelofDegree X := by
  refine (starLindelofDegree_le_iff (aleph0_le_starLindelofDegree X)).mpr fun _ ho hu ↦ ?_
  obtain ⟨V, hm, hv, he⟩ := starLindelofDegree_on_image hf ho hu
  exact ⟨V, hm, hv, eq_univ_of_forall (hs.forall.mpr he)⟩

/-- Homeomorphism invariance of weak extent. -/
theorem weakExtent_homeomorph (e : X ≃ₜ Y) : weakExtent X = weakExtent Y :=
  le_antisymm (weakExtent_le_of_continuous_surjective e.symm.continuous e.symm.surjective)
    (weakExtent_le_of_continuous_surjective e.continuous e.surjective)

/-- Homeomorphism invariance of the star-Lindelöf degree. -/
theorem starLindelofDegree_homeomorph (e : X ≃ₜ Y) :
    starLindelofDegree X = starLindelofDegree Y :=
  le_antisymm (starLindelofDegree_le_of_continuous_surjective e.symm.continuous e.symm.surjective)
    (starLindelofDegree_le_of_continuous_surjective e.continuous e.surjective)

variable (X Y)

/-- Weak extent on a binary sum is the maximum. -/
theorem weakExtent_sum : weakExtent (X ⊕ Y) = max (weakExtent X) (weakExtent Y) := by
  have hk := (aleph0_le_weakExtent X).trans (le_max_left _ (weakExtent Y))
  refine le_antisymm ((weakExtent_le_iff hk).mpr ?_)
    (max_le_of_sum_surjections X Y (aleph0_le_weakExtent _)
      (weakExtent_le_lindelofDegree X) (weakExtent_le_lindelofDegree Y)
      (fun _ ↦ weakExtent_le_of_continuous_surjective)
      (fun _ ↦ weakExtent_le_of_continuous_surjective))
  intro U ho hu
  obtain ⟨A, ha, hd⟩ := weakExtent_on_image continuous_inl ho hu
  obtain ⟨B, hb, he⟩ := weakExtent_on_image continuous_inr ho hu
  refine ⟨A ∪ B, mk_union_le_of_bounds hk (ha.trans (le_max_left ..)) (hb.trans (le_max_right ..)),
    eq_univ_of_forall ?_⟩
  rintro (x | y)
  · exact star_mono subset_union_left (hd x)
  exact star_mono subset_union_right (he y)

/-- The star-Lindelöf degree on a binary sum is the maximum. -/
theorem starLindelofDegree_sum :
    starLindelofDegree (X ⊕ Y) = max (starLindelofDegree X) (starLindelofDegree Y) := by
  have hk := (aleph0_le_starLindelofDegree X).trans (le_max_left _ (starLindelofDegree Y))
  refine le_antisymm ((starLindelofDegree_le_iff hk).mpr ?_)
    (max_le_of_sum_surjections X Y (aleph0_le_starLindelofDegree _)
      ((starLindelofDegree_le_weakExtent X).trans (weakExtent_le_lindelofDegree X))
      ((starLindelofDegree_le_weakExtent Y).trans (weakExtent_le_lindelofDegree Y))
      (fun _ ↦ starLindelofDegree_le_of_continuous_surjective)
      (fun _ ↦ starLindelofDegree_le_of_continuous_surjective))
  intro U ho hu
  obtain ⟨A, ha, hv, hd⟩ := starLindelofDegree_on_image continuous_inl ho hu
  obtain ⟨B, hb, hw, he⟩ := starLindelofDegree_on_image continuous_inr ho hu
  refine ⟨A ∪ B, mk_union_le_of_bounds hk (ha.trans (le_max_left ..)) (hb.trans (le_max_right ..)),
    union_subset hv hw, eq_univ_of_forall ?_⟩
  rintro (x | y)
  · exact star_mono (sUnion_mono subset_union_left) (hd x)
  exact star_mono (sUnion_mono subset_union_right) (he y)

/-- Projection onto the first factor bounds weak extent from below. -/
theorem weakExtent_le_prod_left [Nonempty Y] : weakExtent X ≤ weakExtent (X × Y) :=
  weakExtent_le_of_continuous_surjective continuous_fst Prod.fst_surjective

/-- Projection onto the second factor bounds weak extent from below. -/
theorem weakExtent_le_prod_right [Nonempty X] : weakExtent Y ≤ weakExtent (X × Y) :=
  weakExtent_le_of_continuous_surjective continuous_snd Prod.snd_surjective

/-- Projection onto the first factor bounds the star-Lindelöf degree from below. -/
theorem starLindelofDegree_le_prod_left [Nonempty Y] :
    starLindelofDegree X ≤ starLindelofDegree (X × Y) :=
  starLindelofDegree_le_of_continuous_surjective continuous_fst Prod.fst_surjective

/-- Projection onto the second factor bounds the star-Lindelöf degree from below. -/
theorem starLindelofDegree_le_prod_right [Nonempty X] :
    starLindelofDegree Y ≤ starLindelofDegree (X × Y) :=
  starLindelofDegree_le_of_continuous_surjective continuous_snd Prod.snd_surjective

variable (ι : Type u) [Nonempty ι]

/-- Evaluation bounds weak extent from below in a nonempty power. -/
theorem weakExtent_le_power : weakExtent X ≤ weakExtent (ι → X) :=
  weakExtent_le_of_continuous_surjective (continuous_apply (Classical.arbitrary ι))
    fun x ↦ ⟨fun _ ↦ x, rfl⟩

/-- Evaluation bounds the star-Lindelöf degree from below in a nonempty power. -/
theorem starLindelofDegree_le_power : starLindelofDegree X ≤ starLindelofDegree (ι → X) :=
  starLindelofDegree_le_of_continuous_surjective (continuous_apply (Classical.arbitrary ι))
    fun x ↦ ⟨fun _ ↦ x, rfl⟩

end TopologyByExample.Cardinals
