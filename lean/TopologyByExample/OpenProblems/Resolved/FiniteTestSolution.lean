/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Cardinals.GchBaseConsistency
import all TopologyByExample.OpenProblems.Resolved.TallWitnesses

/-!
# The negative consistency direction of Tall's D3

Apply the small-witness theorem already used for D4. Only the power of ℵ₁
is relevant to this argument.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.FiniteTests

open Cardinal Opit1SetTheoretic

/-- If the power of ℵ₁ is its successor, every proposed list is too short. -/
theorem separated_of_power (h : 2 ^ (ℵ₁ : Cardinal.{0}) = Order.succ ℵ₁) :
    ¬ TallSmallWitnessNormalityUnseparated := by
  rintro ⟨X, t, Y, -, -, -, -, -, ⟨F, hs, hb, hc⟩, hn⟩
  rw [h] at hs
  exact hn (TallWitnesses.separated Y F (Order.lt_succ_iff.mp hs) hb hc)

/-- The negative side of TBE-OP-4507 under GCH. -/
theorem op4507 (h : Cardinals.GCH.{0}) : ¬ TallSmallWitnessNormalityUnseparated :=
  separated_of_power (h ℵ₁ aleph0_lt_aleph_one.le)

end TopologyByExample.OpenProblems.Resolved.FiniteTests
