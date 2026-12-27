/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.WeakCoverDegrees

/-!
# Weak and almost Lindelöf degrees under maps and sums

Continuous surjections decrease both degrees. Dense range suffices for the
weak degree. On a sum take the larger of the two degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal hiding univ
open Function Set Topology

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- Pull an open cover back along a continuous map. -/
theorem preimage_open_cover (hf : Continuous f) {U : Set (Set Y)}
    (ho : ∀ u ∈ U, IsOpen u) (hu : ⋃₀ U = univ) :
    (∀ v ∈ Set.preimage f '' U, IsOpen v) ∧ ⋃₀ (Set.preimage f '' U) = univ := by
  refine ⟨?_, by rw [sUnion_image, ← preimage_sUnion, hu, preimage_univ]⟩
  rintro _ ⟨u, h, rfl⟩
  exact (ho _ h).preimage hf

/-- Cover the range of a continuous map by the closure of the selected union. -/
theorem weakLindelofDegree_on_image (hf : Continuous f) {U : Set (Set Y)}
    (ho : ∀ u ∈ U, IsOpen u) (hu : ⋃₀ U = univ) :
    ∃ V ⊆ U, #V ≤ weakLindelofDegree X ∧ ∀ x, f x ∈ closure (⋃₀ V) := by
  obtain ⟨h₁, h₂⟩ := preimage_open_cover hf ho hu
  obtain ⟨A, ha, hm, hd⟩ :=
    (weakLindelofDegree_le_iff (aleph0_le_weakLindelofDegree X)).mp le_rfl _ h₁ h₂
  obtain ⟨V, hv, hc, rfl⟩ := lift_subfamily ha
  rw [sUnion_image, ← preimage_sUnion] at hd
  exact ⟨V, hv, hc.trans hm, fun x ↦ hf.closure_preimage_subset _ (hd x)⟩

/-- Cover the range of a continuous map by closures of selected members. -/
theorem almostLindelofDegree_on_image (hf : Continuous f) {U : Set (Set Y)}
    (ho : ∀ u ∈ U, IsOpen u) (hu : ⋃₀ U = univ) :
    ∃ V ⊆ U, #V ≤ almostLindelofDegree X ∧ ∀ x, ∃ v ∈ V, f x ∈ closure v := by
  obtain ⟨h₁, h₂⟩ := preimage_open_cover hf ho hu
  obtain ⟨A, ha, hm, hd⟩ :=
    (almostLindelofDegree_le_iff (aleph0_le_almostLindelofDegree X)).mp le_rfl _ h₁ h₂
  obtain ⟨V, hv, hc, rfl⟩ := lift_subfamily ha
  refine ⟨V, hv, hc.trans hm, fun x ↦ ?_⟩
  obtain ⟨_, ⟨v, h, rfl⟩, hx⟩ := hd x
  exact ⟨v, h, hf.closure_preimage_subset v hx⟩

/-- A continuous map with dense range decreases the weak Lindelöf degree. -/
theorem weakLindelofDegree_le_of_denseRange (hf : Continuous f) (hd : DenseRange f) :
    weakLindelofDegree Y ≤ weakLindelofDegree X := by
  refine (weakLindelofDegree_le_iff (aleph0_le_weakLindelofDegree X)).mpr fun U ho hu ↦ ?_
  obtain ⟨V, hv, hm, hc⟩ := weakLindelofDegree_on_image hf ho hu
  exact ⟨V, hv, hm, fun y ↦ closure_minimal (range_subset_iff.mpr hc) isClosed_closure (hd y)⟩

/-- The weak Lindelöf degree decreases under continuous surjections. -/
theorem weakLindelofDegree_le_of_continuous_surjective (hf : Continuous f) (hs : Surjective f) :
    weakLindelofDegree Y ≤ weakLindelofDegree X :=
  weakLindelofDegree_le_of_denseRange hf hs.denseRange

/-- The almost Lindelöf degree decreases under continuous surjections. -/
theorem almostLindelofDegree_le_of_continuous_surjective (hf : Continuous f) (hs : Surjective f) :
    almostLindelofDegree Y ≤ almostLindelofDegree X := by
  refine (almostLindelofDegree_le_iff (aleph0_le_almostLindelofDegree X)).mpr fun U ho hu ↦ ?_
  obtain ⟨V, hv, hm, hc⟩ := almostLindelofDegree_on_image hf ho hu
  exact ⟨V, hv, hm, hs.forall.mpr hc⟩

variable (X Y)

/-- For a degree bounded by the Lindelöf degree, continuous surjections onto nonempty
summands suffice to prove the lower bound for a sum. -/
theorem max_le_of_sum_surjections {κ a b : Cardinal.{u}} (hk : ℵ₀ ≤ κ)
    (ha : a ≤ lindelofDegree X) (hb : b ≤ lindelofDegree Y)
    (hl : ∀ f : X ⊕ Y → X, Continuous f → Surjective f → a ≤ κ)
    (hr : ∀ f : X ⊕ Y → Y, Continuous f → Surjective f → b ≤ κ) :
    max a b ≤ κ := by
  apply max_le
  · cases isEmpty_or_nonempty X with
    | inl h => exact ha.trans ((lindelofDegree_eq_aleph0_iff.mpr inferInstance).le.trans hk)
    | inr h =>
      exact hl (Sum.elim id (fun _ ↦ h.some)) (continuous_id.sumElim continuous_const)
        fun x ↦ ⟨Sum.inl x, rfl⟩
  · cases isEmpty_or_nonempty Y with
    | inl h => exact hb.trans ((lindelofDegree_eq_aleph0_iff.mpr inferInstance).le.trans hk)
    | inr h =>
      exact hr (Sum.elim (fun _ ↦ h.some) id) (continuous_const.sumElim continuous_id)
        fun y ↦ ⟨Sum.inr y, rfl⟩

/-- On a binary sum the weak Lindelöf degree is the larger of the two degrees. -/
theorem weakLindelofDegree_sum :
    weakLindelofDegree (X ⊕ Y) = max (weakLindelofDegree X) (weakLindelofDegree Y) := by
  have hk := (aleph0_le_weakLindelofDegree X).trans (le_max_left _ (weakLindelofDegree Y))
  apply le_antisymm
  · refine (weakLindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
    obtain ⟨V, hv, hm, hd⟩ := weakLindelofDegree_on_image continuous_inl ho hu
    obtain ⟨W, hw, hn, he⟩ := weakLindelofDegree_on_image continuous_inr ho hu
    refine ⟨V ∪ W, union_subset hv hw,
      mk_union_le_of_bounds hk (hm.trans (le_max_left ..)) (hn.trans (le_max_right ..)), ?_⟩
    rintro (x | y)
    · exact closure_mono (sUnion_mono subset_union_left) (hd x)
    · exact closure_mono (sUnion_mono subset_union_right) (he y)
  · exact max_le_of_sum_surjections X Y (aleph0_le_weakLindelofDegree _)
      ((weakLindelofDegree_le_almostLindelofDegree _).trans
        (almostLindelofDegree_le_lindelofDegree _))
      ((weakLindelofDegree_le_almostLindelofDegree _).trans
        (almostLindelofDegree_le_lindelofDegree _))
      (fun _ ↦ weakLindelofDegree_le_of_continuous_surjective)
      (fun _ ↦ weakLindelofDegree_le_of_continuous_surjective)

/-- On a binary sum the almost Lindelöf degree is the larger of the two degrees. -/
theorem almostLindelofDegree_sum :
    almostLindelofDegree (X ⊕ Y) = max (almostLindelofDegree X) (almostLindelofDegree Y) := by
  have hk := (aleph0_le_almostLindelofDegree X).trans (le_max_left _ (almostLindelofDegree Y))
  apply le_antisymm
  · refine (almostLindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
    obtain ⟨V, hv, hm, hd⟩ := almostLindelofDegree_on_image continuous_inl ho hu
    obtain ⟨W, hw, hn, he⟩ := almostLindelofDegree_on_image continuous_inr ho hu
    refine ⟨V ∪ W, union_subset hv hw,
      mk_union_le_of_bounds hk (hm.trans (le_max_left ..)) (hn.trans (le_max_right ..)), ?_⟩
    rintro (x | y)
    · obtain ⟨v, h, hx⟩ := hd x
      exact ⟨v, Or.inl h, hx⟩
    · obtain ⟨w, h, hy⟩ := he y
      exact ⟨w, Or.inr h, hy⟩
  · exact max_le_of_sum_surjections X Y (aleph0_le_almostLindelofDegree _)
      (almostLindelofDegree_le_lindelofDegree _) (almostLindelofDegree_le_lindelofDegree _)
      (fun _ ↦ almostLindelofDegree_le_of_continuous_surjective)
      (fun _ ↦ almostLindelofDegree_le_of_continuous_surjective)

variable {X Y}

/-- The weak Lindelöf degree is invariant under homeomorphism. -/
theorem weakLindelofDegree_homeomorph (e : X ≃ₜ Y) :
    weakLindelofDegree X = weakLindelofDegree Y :=
  le_antisymm (weakLindelofDegree_le_of_denseRange e.symm.continuous e.symm.surjective.denseRange)
    (weakLindelofDegree_le_of_denseRange e.continuous e.surjective.denseRange)

/-- The almost Lindelöf degree is invariant under homeomorphism. -/
theorem almostLindelofDegree_homeomorph (e : X ≃ₜ Y) :
    almostLindelofDegree X = almostLindelofDegree Y :=
  le_antisymm (almostLindelofDegree_le_of_continuous_surjective e.symm.continuous e.symm.surjective)
    (almostLindelofDegree_le_of_continuous_surjective e.continuous e.surjective)

variable (X Y)

/-- Projection to the first factor for the weak degree. -/
theorem weakLindelofDegree_le_prod_left [Nonempty Y] :
    weakLindelofDegree X ≤ weakLindelofDegree (X × Y) :=
  weakLindelofDegree_le_of_continuous_surjective continuous_fst Prod.fst_surjective

/-- Projection to the second factor for the weak degree. -/
theorem weakLindelofDegree_le_prod_right [Nonempty X] :
    weakLindelofDegree Y ≤ weakLindelofDegree (X × Y) :=
  weakLindelofDegree_le_of_continuous_surjective continuous_snd Prod.snd_surjective

/-- Projection to the first factor for the almost degree. -/
theorem almostLindelofDegree_le_prod_left [Nonempty Y] :
    almostLindelofDegree X ≤ almostLindelofDegree (X × Y) :=
  almostLindelofDegree_le_of_continuous_surjective continuous_fst Prod.fst_surjective

/-- Projection to the second factor for the almost degree. -/
theorem almostLindelofDegree_le_prod_right [Nonempty X] :
    almostLindelofDegree Y ≤ almostLindelofDegree (X × Y) :=
  almostLindelofDegree_le_of_continuous_surjective continuous_snd Prod.snd_surjective

variable (I : Type) [Nonempty I]

/-- Projection to one coordinate for the weak degree. -/
theorem weakLindelofDegree_le_power :
    weakLindelofDegree X ≤ weakLindelofDegree (I → X) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  exact weakLindelofDegree_le_of_continuous_surjective (continuous_apply i)
    fun x ↦ ⟨fun _ ↦ x, rfl⟩

/-- Projection to one coordinate for the almost degree. -/
theorem almostLindelofDegree_le_power :
    almostLindelofDegree X ≤ almostLindelofDegree (I → X) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  exact almostLindelofDegree_le_of_continuous_surjective (continuous_apply i)
    fun x ↦ ⟨fun _ ↦ x, rfl⟩

end TopologyByExample.Cardinals
