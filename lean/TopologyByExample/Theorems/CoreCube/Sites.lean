/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.RowLabels

/-!
# Recognizing the sites of the marked chains

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

open CoreBase

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

variable (H : ChainData A S T) (e : Space A S T ≃ₜ Space A S T)

include H

omit H in
theorem strict_pred {d : A.D} {x : Space A S T} (h : x ⤳ row (d, 0) (some 0))
    (hne : x ≠ row (d, 0) (some 0)) : ∃ b : A.B, x = base b ∧ b ⤳ d.val := by
  cases x with
  | base b => exact ⟨b, rfl, base_specializes.mp h⟩
  | row r i =>
    obtain ⟨j, he, hj⟩ := above_row h
    obtain ⟨hr, hi⟩ := row.inj he
    subst r j
    cases i with
    | none => exact hj.elim
    | some n =>
      have hn : n = 0 := Nat.eq_zero_of_le_zero hj
      exact (hne (by rw [hn])).elim
  | left s =>
    obtain ⟨_, he, _⟩ := above_left h
    cases he
  | right t =>
    obtain ⟨_, he, _⟩ := above_right h
    cases he

theorem site_image (d : A.D) :
    ∃ b : A.B, e (base d.val) = base b ∧ b ⤳ d.val := by
  apply strict_pred
  · have h : (base d.val : Space A S T) ⤳ row (d, 0) (some 0) := foot_specializes _
    simpa only [row_fixed H e] using h.map e.continuous
  · intro he
    have := e.injective (he.trans (row_fixed H e _ _).symm)
    cases this

theorem site_fixed [T0Space A.B] (d : A.D) : e (base d.val) = base d.val := by
  obtain ⟨b, hb, hbd⟩ := site_image H e d
  obtain ⟨c, hc, hcd⟩ := site_image H e.symm d
  have h : e.symm (base d.val) ⤳ base d.val :=
    hc.symm ▸ hcd.map continuous_base
  have h' := h.map e.continuous
  rw [e.apply_symm_apply, hb] at h'
  exact hb.trans (congrArg base (hbd.antisymm (embedding_base.isInducing.specializes_iff.mp h')).eq)

theorem row_preimage (x : Space A S T) (r : A.Index) (i : Option ℕ) :
    e x = row r i ↔ x = row r i := by
  rw [eq_comm, ← e.symm_apply_eq, row_fixed H e.symm, eq_comm]

theorem site_preimage [T0Space A.B] (x : Space A S T) (d : A.D) :
    e x = base d.val ↔ x = base d.val := by
  rw [eq_comm, ← e.symm_apply_eq, site_fixed H e.symm, eq_comm]

end Space

end TopologyByExample.CoreCube
