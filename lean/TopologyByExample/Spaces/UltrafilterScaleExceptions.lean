/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleSelection

/-!
# Countably many exceptional slices

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {U : Filter ℕ} {ι : ℕ → Type*}

/-- At stage n add the selections on the first n + 1 exceptional slices. -/
theorem Chooses.except (hu : U ≤ atTop) (h : Chooses U Y)
    (V : ∀ n, ι n → Set (X × Y)) (ho : ∀ n i, IsOpen (V n i))
    (hc : ∀ n z, ∃ i, z ∈ V n i) {E : Set X} (he : E.Countable)
    (F : ∀ n, Finset (ι n)) (hf : ∀ x ∉ E, ∀ y, ∀ᶠ n in U, ∃ i ∈ F n, (x, y) ∈ V n i) :
    ∃ G : ∀ n, Finset (ι n), ∀ z, ∀ᶠ n in U, ∃ i ∈ G n, z ∈ V n i := by
  classical
  cases isEmpty_or_nonempty X with
  | inl hX => exact ⟨F, fun z ↦ isEmptyElim z.1⟩
  | inr hX =>
    obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp he
    choose T ht using fun k ↦ h.select (fun n i ↦ (fun y ↦ (e k, y)) ⁻¹' V n i)
      (fun n i ↦ (ho n i).preimage (continuous_const.prodMk continuous_id))
      (fun n y ↦ hc n (e k, y))
    refine ⟨fun n ↦ F n ∪ (Finset.range (n + 1)).biUnion (fun k ↦ T k n), ?_⟩
    rintro ⟨x, y⟩
    by_cases hx : x ∈ E
    · obtain ⟨k, rfl⟩ := he hx
      filter_upwards [ht k y, (eventually_ge_atTop k).filter_mono hu] with n ⟨i, hi, hxy⟩ hn
      exact ⟨i, Finset.mem_union_right _ (Finset.mem_biUnion.mpr
        ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hn), hi⟩), hxy⟩
    filter_upwards [hf x hx y] with n ⟨i, hi, hxy⟩
    exact ⟨i, Finset.mem_union_left _ hi, hxy⟩

end TopologyByExample.MichaelScale
