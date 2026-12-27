/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestTips
public import TopologyByExample.Theorems.SeparationMore

/-!
# A countable decomposition into closed discrete sets

Use the set of all tips and the isolated rows of each height.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

/-- Level zero contains the tips. A row lies one level above its height. -/
def level : D.Space → ℕ
  | tip _ => 0
  | row r => r.height + 1

theorem scattered : ScatteredSpace D.Space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases h : ∃ r, row r ∈ S
  · obtain ⟨r, hr⟩ := h
    exact ⟨_, hr, _, (D.row_open r).mem_nhds rfl, inter_subset_left⟩
  obtain ⟨y | r, hx⟩ := hs
  · refine ⟨_, hx, _, (D.patch_open y ∅ 0).mem_nhds (D.mem_patch _ _ _), ?_⟩
    rintro (z | q) ⟨hz, hq⟩
    · exact congrArg tip (show z = y from hz)
    exact (h ⟨q, hq⟩).elim
  exact (h ⟨r, hx⟩).elim

theorem bounded_closed {F : Set D.Space} (n : ℕ) (h : ∀ x ∈ F, D.level x ≤ n) :
    IsClosed F := by
  refine isOpen_compl_iff.mp (D.open_iff.mpr fun y hy ↦ ⟨∅, n, ?_⟩)
  rintro (z | r) hx hf
  · exact hy ((show z = y from hx) ▸ hf)
  exact (Nat.not_succ_le_self _) ((show r.height + 1 ≤ n from h _ hf).trans hx.1)

theorem level_discrete (n : ℕ) : IsDiscrete {x | D.level x = n} := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro (y | r) hx
  · refine ⟨_, D.patch_open y ∅ n, subset_antisymm ?_
      (singleton_subset_iff.mpr ⟨D.mem_patch _ _ _, hx⟩)⟩
    rintro (z | q) ⟨h, he⟩
    · exact congrArg tip (show z = y from h)
    exact (Nat.not_succ_le_self _ ((show q.height + 1 = n from he).le.trans h.1)).elim
  exact ⟨_, D.row_open r, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩

theorem subset_gdelta (A : Set D.Space) : IsGδ A := by
  let F (n : ℕ) := {x | x ∉ A ∧ D.level x ≤ n}
  have he : A = ⋂ n, (F n)ᶜ := by
    ext x
    rw [mem_iInter]
    exact ⟨fun ha _ h ↦ h.1 ha, fun h ↦ Classical.byContradiction fun hn ↦
      h (D.level x) ⟨hn, le_rfl⟩⟩
  rw [he]
  exact IsGδ.iInter_of_isOpen fun n ↦ (D.bounded_closed (F := F n) n fun _ h ↦ h.2).isOpen_compl

theorem gdelta : GDeltaSpace D.Space := ⟨fun {_} _ ↦ D.subset_gdelta _⟩

end TopologyByExample.FiniteTests.Data
