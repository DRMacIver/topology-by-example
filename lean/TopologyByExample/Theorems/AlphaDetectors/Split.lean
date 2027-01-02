/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleArrow

/-!
# Second countable subspaces of the double arrow

Each point is the first or last point of an open set. In any
second countable subspace the same can be arranged with a member
of a countable base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DoubleArrow

theorem open_cut (p : DoubleArrow) : IsOpen (Iic p) ∨ IsOpen (Ici p) := by
  induction p using induction with
  | lower x hx =>
    left
    rcases (unitInterval.le_one' (t := x)).lt_or_eq with h1 | rfl
    · rw [← (lower_covBy_upper (hx' := h1)).Iio_eq]
      exact isOpen_Iio
    have he : Iic (lower 1 hx) = univ := eq_univ_of_forall fun y ↦ by
      induction y using induction with
      | lower z hz => exact lower_le_lower.mpr unitInterval.le_one'
      | upper z hz => exact upper_le_lower.mpr hz
    rw [he]
    exact isOpen_univ
  | upper x hx =>
    right
    rcases (unitInterval.nonneg' (t := x)).lt_or_eq with h0 | rfl
    · rw [← (lower_covBy_upper (hx := h0)).Ioi_eq]
      exact isOpen_Ioi
    have he : Ici (upper 0 hx) = univ := eq_univ_of_forall fun y ↦ by
      induction y using induction with
      | lower z hz => exact upper_le_lower.mpr hz
      | upper z hz => exact upper_le_upper.mpr unitInterval.nonneg'
    rw [he]
    exact isOpen_univ

/-- Any continuous image of a second countable space in the double
arrow is countable. -/
theorem countable_range {X : Type*} [TopologicalSpace X] [SecondCountableTopology X]
    {f : X → DoubleArrow} (hf : Continuous f) : (range f).Countable := by
  let A (U : Set X) := {y | IsGreatest (f '' U) y}
  let B (U : Set X) := {y | IsLeast (f '' U) y}
  have ha (U) : (A U).Subsingleton := fun _ h _ h' ↦ h.unique h'
  have hb (U) : (B U).Subsingleton := fun _ h _ h' ↦ h.unique h'
  obtain ⟨C, hc, _, he⟩ := exists_countable_basis X
  apply (hc.biUnion fun U _ ↦ (ha U).countable.union (hb U).countable).mono
  rintro _ ⟨x, rfl⟩
  rcases open_cut (f x) with ho | ho
  · obtain ⟨U, hu, hm, hs⟩ := he.exists_subset_of_mem_open (a := x) (le_refl (f x)) (ho.preimage hf)
    exact mem_iUnion₂.mpr ⟨U, hu, .inl ⟨mem_image_of_mem _ hm, image_subset_iff.mpr hs⟩⟩
  obtain ⟨U, hu, hm, hs⟩ := he.exists_subset_of_mem_open (a := x) (le_refl (f x)) (ho.preimage hf)
  exact mem_iUnion₂.mpr ⟨U, hu, .inr ⟨mem_image_of_mem _ hm, image_subset_iff.mpr hs⟩⟩

/-- A continuous countable-to-one map into the double arrow has
no uncountable second countable subspace in the domain. -/
theorem countable_subspace {X : Type*} [TopologicalSpace X]
    {f : X → DoubleArrow} (hf : Continuous f) (hc : ∀ t, (f ⁻¹' {t}).Countable)
    (D : Set X) [SecondCountableTopology D] : D.Countable := by
  have h := countable_range (hf.comp (continuous_subtypeVal (p := (· ∈ D))))
  exact (h.biUnion (fun t _ ↦ hc t)).mono fun x hx ↦
    mem_iUnion₂.mpr ⟨f x, mem_range.mpr ⟨⟨x, hx⟩, rfl⟩, rfl⟩

end TopologyByExample.DoubleArrow
