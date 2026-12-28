/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceEmbedding
public import TopologyByExample.Spaces.EscapingTracePrescribe

/-!
# An ultrafilter realizing countably many basic sets

When all finite tests have a common point, their integer traces have
arbitrarily late common points. Follow an increasing sequence of such
points with a single support.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Filter Topology

variable {X : Type} [TopologicalSpace X] (M : Data X) (B : ℕ → M.core.base)

theorem finite_test (k : ℕ) (hx : ∃ x : X, ∀ n ≤ k, x ∈ (B n).val) (m : ℕ) :
    ∃ r ≥ m, ∀ n ≤ k, r ∈ M.core.trace (B n) := by
  obtain ⟨x, hx⟩ := hx
  have ho : IsOpen (⋂ n ∈ Iic k, (B n).val) :=
    (finite_Iic k).isOpen_biInter fun n _ ↦ M.core.basis.isOpen (B n).property
  obtain ⟨V, hv, hp, hs⟩ := M.core.basis.exists_subset_of_mem_open
    (show x ∈ ⋂ n ∈ Iic k, (B n).val from mem_iInter₂.mpr hx) ho
  let i : M.core.base := ⟨V, hv⟩
  have he : ∀ᶠ r in atTop, ∀ n ∈ Iic k, r ∈ M.core.trace i → r ∈ M.core.trace (B n) :=
    (finite_Iic k).eventually_all.mpr fun n hn ↦
      M.core.valid.inclusion (i := i) (j := B n) (hs.trans (iInter₂_subset n hn))
  obtain ⟨N, hN⟩ := eventually_atTop.mp he
  obtain ⟨r, hr, hi⟩ := M.core.valid.infinite i ⟨x, hp⟩ (max m N)
  exact ⟨r, (le_max_left _ _).trans hr,
    fun n hn ↦ hN r ((le_max_right _ _).trans hr) n hn hi⟩

theorem diagonal (h : ∀ k, ∃ x : X, ∀ n ≤ k, x ∈ (B n).val) :
    ∃ i, (M.support i).Infinite ∧ ∀ n, (B n).val ∈ M.point i := by
  obtain ⟨r, hr, hr'⟩ := increasing_choice fun k ↦ M.finite_test B k (h k)
  obtain ⟨i, hi⟩ := M.meets (range r) (infinite_range_of_injective hr.injective)
  refine ⟨i, hi.mono inter_subset_left, fun n ↦ ?_⟩
  obtain ⟨K, hK⟩ := eventually_atTop.mp (M.decides i (B n))
  obtain ⟨_, ⟨ha, ⟨k, rfl⟩⟩, hk⟩ := hi.exists_gt (max K (r n))
  have hn : n ≤ k := hr.le_iff_le.mp ((le_max_right _ _).trans hk.le)
  exact (hK _ ((le_max_left _ _).trans hk.le) ha).mp (hr' k n hn)

end TopologyByExample.EscapingTraces.Data
