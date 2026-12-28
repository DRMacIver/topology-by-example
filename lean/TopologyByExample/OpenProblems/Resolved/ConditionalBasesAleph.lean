/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.Resolved.ConditionalBasesWeak

/-!
# A weakly null sequence of length ω₂ with no unconditional subsequence

This is a block variant of the argument of J. López-Abad and S. Todorcevic,
*Positional graphs and conditional structure of weakly null sequences*, §§4–5.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Positional


open Cardinal PorterWoodsMonkSetTheory

/-- TBE-OP-0371. The threshold fails already for the finite-exception definition of weak
nullity. Each exceptional set is therefore bounded in the prescribed well-order. -/
theorem op0371 : ¬ BanachWeaklyNullUnconditionalSubsequenceThresholdAlephTwo := by
  intro h
  let I := (aleph.{0} 2).ord.ToType
  have card : #I = aleph 2 := mk_ord_toType _
  have : Infinite I := Cardinal.aleph0_le_mk_iff.mp (card ▸ aleph0_le_aleph 2)
  have : NoMaxOrder I := Cardinal.noMaxOrder (aleph0_le_aleph 2)
  obtain ⟨P, ready⟩ := colouring
  have weak (φ : Space P →L[ℝ] ℝ) (ε : ℝ) (hp : 0 < ε) :
      ∃ a : I, ∀ b : I, a ≤ b → |φ (vector P b)| < ε := by
    obtain ⟨c, hc⟩ := (finite_exception P φ ε hp).bddAbove
    obtain ⟨a, ca⟩ := exists_gt c
    exact ⟨a, fun b ab => lt_of_not_ge fun bad => (ca.trans_le ab).not_ge (hc bad)⟩
  obtain ⟨s, C, mono, pos, bound⟩ :=
    h (Space P) I card small_segment (vector P) (vector_ne P) weak
  obtain ⟨U, hu⟩ := ready s mono
  exact no_multipliers P hu pos bound

end TopologyByExample.OpenProblems.Resolved.Positional

