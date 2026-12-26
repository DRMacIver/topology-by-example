/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Last

/-!
# Closed discrete tuples in the next power

Each point has a neighbourhood omitting all but at most one of the chosen tuples.
Bounding a countable set of row indices also witnesses failure of Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

namespace Blocks

open Order

variable {n : ℕ} (B : Blocks n)

/-- The neighbourhood testing smallness along one row. -/
def test (ξ : Ω) : Set (Fin (n + 1) → B.group) :=
  ⋂ i, {x | rows x (B.row ξ) i < 1}

theorem open_test (ξ) : IsOpen (B.test ξ) :=
  isOpen_iInter_of_finite fun i ↦ isOpen_lt
    ((continuous_apply i).comp ((continuous_apply (B.row ξ)).comp rows_embedding.continuous))
    continuous_const

theorem test_of_zero {x : Fin (n + 1) → B.group} {ξ} (h : rows x (B.row ξ) = 0) :
    x ∈ B.test ξ :=
  mem_iInter.mpr fun i ↦ show rows x (B.row ξ) i < 1 by rw [h]; exact zero_lt_one

theorem point_notMem_test {ξ η} (h : ξ ≤ η) : B.point η ∉ B.test ξ := by
  obtain ⟨i, hi⟩ := B.hit h
  intro he
  have hh : (B.point η i).val (B.row ξ) < 1 := mem_iInter.mp he i
  rw [point_apply] at hh
  exact hi.not_gt hh

theorem rows_point_zero {ξ η a} (h : ξ < η) (ha : B.row η ≤ a) :
    rows (B.point ξ) a = 0 := by
  funext i
  rw [rows, point_apply]
  exact column_eq _ ((B.sep h i).le.trans ha)

theorem cover_test : univ ⊆ ⋃ ξ, B.test ξ := by
  intro x _
  obtain ⟨ξ, hx, _⟩ := last_block x
  exact mem_iUnion.mpr ⟨_, B.test_of_zero hx⟩

theorem not_lindelof : ¬LindelofSpace (Fin (n + 1) → B.group) := by
  intro h
  obtain ⟨s, hs, hu⟩ := isLindelof_univ.elim_countable_subcover B.test B.open_test B.cover_test
  obtain ⟨ξ, hξ⟩ := OmegaOne.bddAbove_of_countable hs
  obtain ⟨η, hη, hy⟩ := mem_iUnion₂.mp (hu (mem_univ (B.point ξ)))
  exact B.point_notMem_test (hξ hη) hy

theorem point_injective : Function.Injective B.point := by
  have hne (ξ η) (h : ξ < η) : B.point ξ ≠ B.point η := by
    intro e
    have hh := B.test_of_zero (B.rows_point_zero h le_rfl)
    rw [e] at hh
    exact B.point_notMem_test le_rfl hh
  intro ξ η e
  exact le_antisymm (not_lt.mp fun h ↦ hne _ _ h e.symm) (not_lt.mp fun h ↦ hne _ _ h e)

theorem near_one_point (x : Fin (n + 1) → B.group) :
    ∃ ξ, ∀ᶠ y in 𝓝 x, ∀ η, y = B.point η → η = ξ := by
  obtain ⟨ξ, hx, h⟩ := last_block x
  have ht := (B.open_test _).mem_nhds (B.test_of_zero hx)
  have hlow : ∀ᶠ y in 𝓝 x, ∀ η, y = B.point η → ξ ≤ η := by
    rcases h with rfl | ⟨a, ha, hn⟩
    · exact Eventually.of_forall fun _ _ _ ↦ bot_le
    have ho : IsOpen {y : Fin (n + 1) → B.group | rows y a ≠ 0} :=
      isOpen_ne_fun ((continuous_apply a).comp rows_embedding.continuous) continuous_const
    filter_upwards [ho.mem_nhds hn] with y hy η e
    subst y
    exact not_lt.mp fun hη ↦ hy (B.rows_point_zero hη ha)
  refine ⟨ξ, ?_⟩
  filter_upwards [ht, hlow] with y hy hy' η e
  refine le_antisymm (not_lt.mp fun hlt ↦ ?_) (hy' η e)
  exact B.point_notMem_test (succ_le_of_lt hlt) (e ▸ hy)

/-- Every subset of the chosen family is closed in the full power. -/
theorem closed_points (T : Set Ω) : IsClosed (B.point '' T) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨ξ, hξ⟩ := B.near_one_point x
  by_cases h : ξ ∈ T
  · have hn : x ∈ ({B.point ξ} : Set _)ᶜ := fun e ↦ hx ⟨ξ, h, (mem_singleton_iff.mp e).symm⟩
    filter_upwards [hξ, isClosed_singleton.isOpen_compl.mem_nhds hn] with y hy hy'
    rintro ⟨η, _, e⟩
    exact hy' (mem_singleton_iff.mpr (e.symm.trans (congrArg B.point (hy η e.symm))))
  filter_upwards [hξ] with y hy
  rintro ⟨η, hη, e⟩
  exact h ((hy η e.symm) ▸ hη)

end Blocks

end TopologyByExample.PengWuPowers
