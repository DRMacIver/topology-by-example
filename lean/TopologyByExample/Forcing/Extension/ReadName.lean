/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Extension.Decisions
import TopologyByExample.Forcing.Model.Functions

/-!
# Monotone ground tables of name membership

Read the elements of a fixed set which belong to the interpretation of
a name. The same table works in every generic extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Ground decisions about a name, simultaneously for every generic filter. -/
theorem ForcingPoset.exists_decisions_of_name {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) {σ Z : ZFSet.{u}} (hσ : σ ∈ M) (ht : IsName P.P σ) (hZ : Z ∈ M) :
    ∃ E ∈ M, (∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E) ∧
      ∀ G, IsGeneric P G → ∀ z ∈ Z, z ∈ val G σ ↔ ∃ p ∈ G, ZFSet.pair p z ∈ E := by
  refine ⟨_, pairSep_mem (definable2_forcesCheckMem P hσ) P.P_mem hZ,
    fun p q z hqp h ↦ ?_, fun G hG z hz ↦ ?_⟩
  · obtain ⟨_, hz, h⟩ := pair_mem_pairSep.mp h
    exact pair_mem_pairSep.mpr ⟨hqp.mem_left, hz, h.mono hqp⟩
  have h := truth_mem hG (check_mem P.one_mem (trans hZ hz)) hσ (isName_check P.one_mem_P z) ht
  rw [val_check hG.one_mem] at h
  exact h.trans ⟨fun ⟨p, hp, h⟩ ↦ ⟨p, hp, pair_mem_pairSep.mpr ⟨hG.subset hp, hz, h⟩⟩,
    fun ⟨p, hp, h⟩ ↦ ⟨p, hp, (pair_mem_pairSep.mp h).2.2⟩⟩

end TopologyByExample.Forcing
