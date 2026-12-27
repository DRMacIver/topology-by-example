/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle017

/-!
# Moving an interior point of the interval while preserving the two ends

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval

theorem move {t u : I} (ht : t ∈ Ioo (0 : I) 1) (hu : u ∈ Ioo (0 : I) 1) :
    ∃ g : I ≃ₜ I, g t = u ∧ g 0 = 0 ∧ g 1 = 1 := by
  obtain ⟨e, he, hf⟩ := HomeoGroups.move_in_interval
    (show t.val ∈ Ioo (0 : ℝ) 1 from ⟨ht.1, ht.2⟩) (show u.val ∈ Ioo (0 : ℝ) 1 from ⟨hu.1, hu.2⟩)
  have h (x : ℝ) : x ∈ I ↔ e x ∈ I := by
    constructor
    · intro hx
      by_contra h'
      have he' := hf (e x) (fun hi ↦ h' (Ioo_subset_Icc_self hi))
      exact h' (e.injective he'.symm ▸ hx)
    · intro hx
      by_contra h'
      rw [hf x (fun hi ↦ h' (Ioo_subset_Icc_self hi))] at hx
      exact h' hx
  exact ⟨e.subtype h, Subtype.ext he, Subtype.ext (hf 0 (by simp)),
    Subtype.ext (hf 1 (by simp))⟩

end TopologyByExample.ArcFibres
