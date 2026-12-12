/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Lower bound on countable powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample

/-- A countable power has size less than the continuum exactly for subsingletons. -/
theorem cardinalityLessThanContinuum_pi_nat_iff {X : Type*} :
    #(ℕ → X) < 𝔠 ↔ Subsingleton X := by
  constructor
  · intro h
    contrapose! h
    rw [mk_arrow, mk_nat, lift_aleph0, lift_uzero, ← two_power_aleph0]
    exact power_le_power_right (two_le_iff.mpr
      (nontrivial_iff.mp h))
  · intro h
    exact mk_le_aleph0.trans_lt aleph0_lt_continuum

end TopologyByExample
