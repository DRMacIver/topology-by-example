/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Avoiding fewer than continuum many countable sets

The estimate uses a uniform countable bound on the fibres and requires no
regularity hypothesis on the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.BiconnectedGroups

/-- Each of fewer than continuum many forbidden sets costs at most countably
many candidates, so a family of size continuum contains a surviving point. -/
theorem cardinal_exclusion {α β : Type} (bad : β → Set α) (hc : 𝔠 ≤ #α) (hb : #β < 𝔠)
    (hbad : ∀ b, (bad b).Countable) : ∃ x, ∀ b, x ∉ bad b := by
  have hu : #(⋃ b, bad b) < 𝔠 := by
    refine (mk_iUnion_le bad).trans_lt <| mul_lt_of_lt aleph0_lt_continuum.le hb ?_
    refine lt_of_le_of_lt ?_ aleph0_lt_continuum
    exact ciSup_le' fun b ↦ mk_le_aleph0_iff.mpr (hbad b).to_subtype
  by_contra! hn
  rw [eq_univ_of_forall (fun x ↦ mem_iUnion.mpr (hn x)), mk_univ] at hu
  exact hu.not_ge hc

end TopologyByExample.BiconnectedGroups
