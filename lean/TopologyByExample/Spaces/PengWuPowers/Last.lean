/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Words

/-!
# The highest active block of a finite tuple

At the row preceding the largest column all smaller terms vanish. Faithful evaluation of
the nonzero coefficient detects the remaining term.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

namespace Blocks

open Order

variable {n k : ℕ} {B : Blocks n}

theorem row_strictMono (B : Blocks n) : StrictMono B.row :=
  fun ξ _ h ↦ (B.lt ξ 0).trans (B.sep h 0)

theorem last_block (x : Fin k → B.group) :
    ∃ ξ, rows x (B.row (succ ξ)) = 0 ∧ (ξ = ⊥ ∨ ∃ a ≥ B.row ξ, rows x a ≠ 0) := by
  classical
  obtain ⟨s, f, hs, hx⟩ := word x
  let t := s.filter fun b ↦ f b ≠ 0
  have he (a) : rows x a = value n t f a := by
    rw [hx s le_rfl]
    symm
    refine Finset.sum_subset (Finset.filter_subset _ _) fun b hb h ↦ ?_
    have hf : f b = 0 := by simpa only [t, Finset.mem_filter, hb, true_and, ne_eq, not_not] using h
    rw [hf, sample_zero, smul_zero]
  rcases t.eq_empty_or_nonempty with hem | hne
  · exact ⟨⊥, by rw [he, hem, value, Finset.sum_empty], Or.inl rfl⟩
  let b := t.max' hne
  have hb : b ∈ t := Finset.max'_mem _ _
  obtain ⟨ξ, j, hj⟩ := hs b (Finset.mem_filter.mp hb).1
  have hr : B.row ξ < b := (B.lt ξ j).trans_eq hj
  have hu : b < B.row (succ ξ) := hj.symm.trans_lt (B.sep (lt_succ ξ) j)
  refine ⟨ξ, ?_, Or.inr ?_⟩
  · rw [he]
    refine Finset.sum_eq_zero fun c hc ↦ ?_
    rw [column_eq n ((show c ≤ b from Finset.le_max' _ c hc).trans hu.le), zero_smul]
  let a := max (B.row ξ) ((t.erase b).sup id)
  have ha : a < b := by
    refine max_lt hr ((Finset.sup_lt_iff (bot_le.trans_lt hr)).mpr fun c hc ↦ ?_)
    obtain ⟨hne', hc'⟩ := Finset.mem_erase.mp hc
    exact lt_of_le_of_ne (Finset.le_max' _ _ hc') hne'
  refine ⟨a, le_max_left _ _, ?_⟩
  rw [he, value, Finset.sum_eq_single_of_mem b hb]
  · exact smul_ne_zero (column_ne _ ha) (sample_ne (Finset.mem_filter.mp hb).2 a)
  · intro c hc hne'
    have hca : c ≤ a := (Finset.le_sup (f := id) (Finset.mem_erase.mpr
      ⟨hne', hc⟩)).trans (le_max_right _ _)
    rw [column_eq n hca, zero_smul]

end Blocks

end TopologyByExample.PengWuPowers
