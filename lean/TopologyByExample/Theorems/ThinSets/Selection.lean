/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ThinSets.Upper

/-!
# A diagonal sequence for a small family of open sets

In a sequential space, a closure point can be approached by one sequence
as far as any given family of fewer than 𝔟 open sets is concerned.
Applied to complements of closed rows this gives an infinite thin subset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.ThinSets

open Set Filter Topology Cardinal CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X] [SequentialSpace X]

/-- Approach a closure point on `ω₁` open sets by a single sequence. -/
theorem exists_sequence (hb : ℵ₁ < boundingNumber) (U : OmegaOne → Set X)
    (ho : ∀ i, IsOpen (U i)) {ι : Type*} (x : ι → X) {p : X} (hp : p ∈ closure (range x)) :
    ∃ u : ℕ → ι, ∀ i, p ∈ U i → ∀ᶠ n in atTop, x (u n) ∈ U i := by
  let S := {y : X | ∃ u : ℕ → ι, ∀ i, y ∈ U i → ∀ᶠ n in atTop, x (u n) ∈ U i}
  have hc : IsClosed S := by
    refine isSeqClosed_iff_isClosed.mp fun y q hy hq ↦ ?_
    choose u hu using hy
    have h (i n) : ∃ k : ℕ, y n ∈ U i → ∀ j ≥ k, x (u n j) ∈ U i := by
      by_cases h : y n ∈ U i
      · obtain ⟨k, hk⟩ := eventually_atTop.1 (hu n i h)
        exact ⟨k, fun _ ↦ hk⟩
      · exact ⟨0, fun hy ↦ (h hy).elim⟩
    choose f hf using h
    obtain ⟨g, hg⟩ := exists_bound hb f
    refine ⟨fun n ↦ u n (g n), fun i hi ↦ ?_⟩
    filter_upwards [hq.eventually ((ho i).mem_nhds hi), hg i] with n hn hgn
    exact hf i n hn _ hgn
  apply closure_minimal (t := S) _ hc hp
  rintro _ ⟨i, rfl⟩
  exact ⟨fun _ ↦ i, fun _ hi ↦ Eventually.of_forall fun _ ↦ hi⟩

/-- If closed rows cover the same points as their interiors, every set without a finite
row cover has an infinite thin subset. The diagonal of the trace lies in the relation. -/
theorem thin [CompactSpace X] (hb : ℵ₁ < boundingNumber)
    (x : OmegaOne → X) (F : OmegaOne → Set X) (hf : ∀ i, IsClosed (F i))
    (hr : ∀ i, x i ∈ F i) (ho : ∀ i, F i ⊆ ⋃ j, interior (F j))
    (c : Set OmegaOne) (hc : ¬ RowCovered (fun i ↦ x ⁻¹' F i) c) :
    ∃ d ⊆ c, d.Infinite ∧ RowThin (fun i ↦ x ⁻¹' F i) d := by
  let z : c → X := fun i ↦ x i
  have h : ∃ p ∈ closure (range z), ∀ i, p ∉ F i := by
    by_contra! h
    have hsub : closure (range z) ⊆ ⋃ j, interior (F j) := fun p hp ↦ by
      obtain ⟨i, hi⟩ := h p hp
      exact ho i hi
    obtain ⟨s, hs⟩ := isClosed_closure.isCompact.elim_finite_subcover _
      (fun _ ↦ isOpen_interior) hsub
    refine hc ⟨s, s.finite_toSet, fun i hi ↦ ?_⟩
    obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hs (subset_closure (mem_range_self (f := z) ⟨i, hi⟩)))
    exact ⟨j, hj, interior_subset (s := F j) hj'⟩
  obtain ⟨p, hp, havoid⟩ := h
  obtain ⟨u, hu⟩ := exists_sequence hb (fun i ↦ (F i)ᶜ) (fun i ↦ (hf i).isOpen_compl) z hp
  let v : ℕ → OmegaOne := fun n ↦ (u n).val
  have hv (i) : ∀ᶠ n in atTop, x (v n) ∉ F i := hu i (havoid i)
  refine ⟨range v, range_subset_iff.mpr fun n ↦ (u n).property, fun hfin ↦ ?_, fun i ↦ ?_⟩
  · obtain ⟨n, hn⟩ := ((eventually_all_finite hfin).mpr fun i _ ↦ hv i).exists
    exact hn _ (mem_range_self n) (hr _)
  · obtain ⟨k, hk⟩ := eventually_atTop.mp (hv i)
    refine ((finite_Iio k).image v).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, lt_of_not_ge fun h ↦ hk n h hn, rfl⟩

end TopologyByExample.ThinSets
