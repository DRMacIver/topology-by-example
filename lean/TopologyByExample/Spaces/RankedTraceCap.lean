/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceCofinal
public import TopologyByExample.Spaces.RankedTraceFirst
public import TopologyByExample.Spaces.CDHBernsteinInstances

/-!
# Capping a cofinal grading on a Bernstein set

Assign all points of the other colour the greatest grade.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

open Cardinal CDHBernstein

/-- One Bernstein colour of the branch space. -/
noncomputable def sparse : Set Branch := code ⁻¹' (CDHBernstein.fixed ℝ).val

theorem sparse_closed {F : Set Branch} (h : IsClosed F) (hs : F ⊆ sparse) :
    F.Countable := by
  have hc : (code '' F).Countable := (CDHBernstein.fixed ℝ).property.closed_countable
    (h.isCompact.image code_continuous).isClosed (image_subset_iff.mpr hs)
  exact (hc.preimage code_injective).mono (subset_preimage_image _ _)

theorem sparse_card : #sparse = 𝔠 := by
  have hu : ¬(range code).Countable := by
    rw [← le_aleph0_iff_set_countable, mk_range_eq _ code_injective, branch_card]
    exact aleph0_lt_continuum.not_ge
  have h := (CDHBernstein.fixed ℝ).property.trace (isCompact_range code_continuous).isClosed hu
  rw [inter_comm, ← image_preimage_eq_inter_range, mk_image_eq code_injective] at h
  exact h

/-- An injection from the countable ordinals into the Bernstein colour. -/
noncomputable def mark : OmegaOne ↪ sparse := Classical.choice
  (show #OmegaOne ≤ #sparse by rw [omega_card, sparse_card]; exact aleph_one_le_continuum)

/-- Countable ordinals on one colour and a greatest grade elsewhere. -/
noncomputable def cap (x : Branch) : WithTop OmegaOne := by
  classical
  exact if hx : x ∈ sparse then ↑(invFun mark ⟨x, hx⟩) else ⊤

theorem cap_hit (i : OmegaOne) : cap (mark i).val = i := by
  simp [cap, (mark i).property, leftInverse_invFun mark.injective i]

theorem cap_top {x : Branch} (hx : x ∉ sparse) : cap x = ⊤ := by
  simp [cap, hx]

end TopologyByExample.RankedTrace
