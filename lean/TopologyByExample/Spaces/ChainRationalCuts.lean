/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenSetCount
public import TopologyByExample.Spaces.RationalUpperSets
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Analysis.Real.Cardinality

/-!
# Open sets of the rational chain

Strict upper cuts at distinct real numbers yield distinct open subsets of the rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample.RationalUpperSets

/-- With the upper set topology the rationals have continuum many open sets. -/
theorem openSetCount_eq_continuum : Cardinals.openSetCount RationalUpperSets = 𝔠 := by
  let val : RationalUpperSets → ℚ := fun q ↦ q
  let cut (r : ℝ) : Opens RationalUpperSets :=
    ⟨{q | r < (val q : ℝ)}, (isOpen_iff _).2 fun a b hab ha ↦
      lt_of_lt_of_le (show r < (val a : ℝ) from ha)
        (show (val a : ℝ) ≤ (val b : ℝ) from Rat.cast_le.mpr hab)⟩
  have hcut : StrictAnti cut := by
    intro r s hrs
    refine lt_of_le_not_ge (fun _ h ↦ hrs.trans h) ?_
    intro h
    obtain ⟨q, hr, hs⟩ := exists_rat_btwn hrs
    exact hs.not_gt (h (show (show RationalUpperSets from q) ∈ cut r from hr))
  apply le_antisymm
  · refine max_le aleph0_le_continuum ((Cardinals.mk_opens_le _).trans ?_)
    exact (power_le_power_left (by norm_num) mk_le_aleph0).trans_eq two_power_aleph0
  · exact mk_real.symm.le.trans ((mk_le_of_injective hcut.injective).trans (le_max_right _ _))

/-- The upper set topology of the rationals is uncountable. -/
theorem not_countablyManyOpenSets : ¬CountablyManyOpenSets RationalUpperSets := by
  rw [← Cardinals.openSetCount_eq_aleph0_iff, openSetCount_eq_continuum]
  exact aleph0_lt_continuum.ne'

end TopologyByExample.RationalUpperSets
