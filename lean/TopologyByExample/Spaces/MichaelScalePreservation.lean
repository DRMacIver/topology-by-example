/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleInitial

/-!
# Products of Michael scales with Hurewicz spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics ScaleSets MichaelModification SelectionPrinciples

namespace Scale

variable (s : Scale)

theorem nonempty : Nonempty s.Space :=
  ⟨point _ (.inl (truncate_mem_finiteSupport (fun _ ↦ false) 0))⟩

variable {Y : Type*} [TopologicalSpace Y]

/-- At 𝔟 = ℵ₁ the Michael scale preserves the Hurewicz property in products. -/
theorem preserves (hb : boundingNumber = ℵ₁) (h : Hurewicz Y) :
    Hurewicz (s.Space × Y) := by
  classical
  have := s.nonempty
  refine hurewicz_iff_indexed.mpr fun {ι} U ho hc ↦ ?_
  obtain ⟨a, F, hf⟩ := s.tail_selection h U ho (fun n p _ y ↦ hc n (p, y))
  obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp (s.countable_initial hb a)
  choose B hb' using fun m ↦ h.select (ι := ι)
    (fun n i ↦ (fun y ↦ (e m, y)) ⁻¹' U n i)
    (fun n i ↦ (ho n i).preimage (continuous_const.prodMk continuous_id))
    (fun n y ↦ hc n (e m, y))
  refine ⟨fun n ↦ F n ∪ (Finset.range (n + 1)).biUnion (fun m ↦ B m n), ?_⟩
  rintro ⟨p, y⟩
  rcases s.split a p with hp | ⟨b, hba, rfl⟩
  · obtain ⟨m, rfl⟩ := he hp
    filter_upwards [hb' m y, eventually_ge_atTop m] with n ⟨i, hi, hy⟩ hm
    exact ⟨i, Finset.mem_union_right _ (Finset.mem_biUnion.mpr
      ⟨m, Finset.mem_range.mpr (Nat.lt_succ_of_le hm), hi⟩), hy⟩
  · filter_upwards [hf b hba y] with n ⟨i, hi, hy⟩
    exact ⟨i, Finset.mem_union_left _ hi, hy⟩

end Scale

end TopologyByExample.MichaelScale
