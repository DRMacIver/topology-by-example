/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleScheepers

/-!
# From Scheepers selections to the Menger property

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

open CoverGames SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

theorem Scheepers.menger (h : Scheepers X) : Wins .point .fin .sequence X := by
  classical
  refine menger_iff_selection.mpr fun V hv ↦ ?_
  have : Nonempty X := (hv 0).toIsCover.nonempty_type
  by_cases hn : ∀ n, NoFiniteSubcover (V n)
  · obtain ⟨F, hf, ho, _⟩ := h V hv hn
    refine ⟨F, hf, isOpenCover_iUnion_selections hv F hf ?_⟩
    intro x
    obtain ⟨_, ⟨n, rfl⟩, hx⟩ := ho.covers x
    obtain ⟨A, ha, hx⟩ := mem_sUnion.mp hx
    exact ⟨n, A, ha, hx⟩
  unfold NoFiniteSubcover at hn
  push Not at hn
  obtain ⟨m, G, hg, hm⟩ := hn
  let F (n : ℕ) := if n = m then G else ∅
  have hf : ∀ n, (F n : Set (Set X)) ⊆ V n := by
    intro n
    by_cases h : n = m
    · subst n
      simpa [F] using hg
    simp [F, h]
  refine ⟨F, hf, isOpenCover_iUnion_selections hv F hf ?_⟩
  intro x
  obtain ⟨A, ha, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ (G : Set (Set X)) by rw [hm]; trivial)
  exact ⟨m, A, by simpa [F] using ha, hx⟩

theorem Scheepers.lindelof (h : Scheepers X) : LindelofSpace X :=
  menger_lindelof h.menger

end TopologyByExample.MichaelScale
