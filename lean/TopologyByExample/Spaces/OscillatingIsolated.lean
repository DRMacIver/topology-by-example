/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OscillatingPairs
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Spaces.MooreLSpace.Category

/-!
# An isolated point among the oscillating pairs

There is no oscillation at ordinal one. All later rows have the same
entry there, whereas the first two rows have distinct labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Order
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OscillatingPairs

/-- One of the two rows at index zero is isolated by the column at index one. -/
theorem isolated : HasIsolatedPoint Space := by
  let α : Ω := succ ⊥
  have different : row (⊥, false) α ≠ row (⊥, true) α :=
    fun h ↦ Bool.false_ne_true (congrArg Prod.snd (eq_of_coord bot_le bot_le h))
  have hex : ∃ e, row (⊥, e) α ≠ colour 0 := by
    by_contra! h
    exact different ((h false).trans (h true).symm)
  obtain ⟨e, he⟩ := hex
  have hs : {point (⊥, e)} =
      (fun x : Space ↦ x.val α) ⁻¹' ({row (⊥, e) α} : Set ℕ) := by
    refine Set.ext fun x ↦ ?_
    obtain ⟨p, rfl⟩ := surjective_point x
    refine ⟨fun h ↦ congrArg (fun x : Space ↦ x.val α) (show point p = _ from h), fun h ↦ ?_⟩
    change row p α = row (⊥, e) α at h
    change point p = _
    rcases le_or_gt p.1 α with hp | hp
    · exact congrArg point (eq_of_coord hp bot_le h)
    have hc : count α p.1 = 0 := osc_succ_bot lowerTraceAxioms _
    rw [row_before hp, hc, zero_smul] at h
    exact (he h.symm).elim
  refine ⟨point (⊥, e), ?_⟩
  rw [hs]
  exact (isOpen_discrete _).preimage (coord_continuous _)

end TopologyByExample.OscillatingPairs
