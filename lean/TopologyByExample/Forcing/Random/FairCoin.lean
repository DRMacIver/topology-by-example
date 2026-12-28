/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Probability.Distributions.Uniform

/-!
# A fair coin

The uniform probability measure on the two truth values. Products of copies of this measure are the
laws of independent coin tosses.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open MeasureTheory

namespace TopologyByExample.Forcing

/-- A fair coin. -/
def fairCoin : Measure Bool := Measure.uniformOfFinset Finset.univ

instance : IsProbabilityMeasure fairCoin := ⟨by
  rw [fairCoin, Measure.uniformOfFinset_apply]
  simp [ENNReal.div_self]⟩

theorem fairCoin_singleton (b : Bool) : fairCoin {b} = 2⁻¹ := by
  rw [fairCoin, Measure.uniformOfFinset_apply_singleton]
  simp

end TopologyByExample.Forcing
