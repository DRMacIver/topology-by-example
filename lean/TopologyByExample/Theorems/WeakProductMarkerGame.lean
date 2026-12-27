/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductMarkers
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# Playing the neighbourhood game using earlier hits

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Markers

variable {Y : Type} [TopologicalSpace Y] {p : Y} {L : Type}

theorem strategy (M : Markers p L) :
    ∃ U : (n : ℕ) → (Fin n → Y) → Set Y, (∀ n s, U n s ∈ 𝓝 p) ∧
      ∀ s : ℕ → Y, (∀ n, s n ∈ U n (past s n)) → Tendsto s atTop (𝓝 p) := by
  let U (n : ℕ) (s : Fin n → Y) :=
    ⋂ j, ⋂ l ∈ {l | s j ∈ M.patch l}, (M.patch l)ᶜ
  refine ⟨U, fun n s ↦ iInter_mem.mpr fun j ↦
    (biInter_mem (M.finite (s j))).mpr fun l _ ↦ M.away l, fun s hs V hv ↦ ?_⟩
  have hh (l) : {n | s n ∈ M.patch l}.Subsingleton := by
    have hn (m n : ℕ) (hm : s m ∈ M.patch l) (hmn : m < n) : s n ∉ M.patch l :=
      mem_iInter₂.mp (mem_iInter.mp (hs n) (⟨m, hmn⟩ : Fin n)) l hm
    intro m hm n hn'
    exact le_antisymm (le_of_not_gt fun h ↦ hn n m hn' h hm)
      (le_of_not_gt fun h ↦ hn m n hm h hn')
  obtain ⟨F, hf⟩ := M.detects _ hv
  rw [← Nat.cofinite_eq_atTop]
  exact mem_cofinite.mpr ((F.finite_toSet.biUnion fun l _ ↦ (hh l).finite).subset
    fun n hn ↦ by_contra fun h ↦ hn (hf _ fun l hl he ↦ h (mem_iUnion₂.mpr ⟨l, hl, he⟩)))

theorem wSpace (h : ∀ p : Y, ∃ L : Type, Nonempty (Markers p L)) : WSpace Y := by
  constructor
  intro p
  obtain ⟨_, ⟨M⟩⟩ := h p
  exact M.strategy

end Markers

end TopologyByExample.WeakProduct
