/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.SquareOmegaOne
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Theorems.SquareSequence.FanTightness

/-!
# Tightness of the square of the `ℵ₂`-fan under the closure-free square principle

TBE-OP-2134 and TBE-OP-1284 ask about the tightness of the square of the sequential fan with `ℵ₂`
spines. The closure-free variant `SquareOmegaOne` of `□_{ω₁}` makes that tightness exceed `ℵ₁`
(`TopologyByExample.SquareSequence.not_forall_topTightness_fan_sq_eq_aleph_one` and
`not_exists_topTightness_fan_sq_lt_aleph_two`), and it is consistent with ZFC
(`TopologyByExample.Forcing.squareOmegaOneConsistentWithZFC`). So the plain statements of both
problems have a consistent negation.

The source poses TBE-OP-2134 under the P-ideal dichotomy, which the model of `SquareOmegaOne` built
by forcing does not satisfy; only the plain statement is settled on its negative side.

This is a formalization of a published result (Todorčević, *Walks on ordinals and their
characteristics*, Corollary 7.1.22) and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-- TBE-OP-2134, negated under `SquareOmegaOne`: not every fan with `ℵ₂` spines has a square of
tightness `ℵ₁`. -/
theorem not_pIdealDichotomyImpliesTightnessSquareSequentialFanAlephOne
    (hS : SquareSequence.SquareOmegaOne) :
    ¬ PIdealDichotomyImpliesTightnessSquareSequentialFanAlephOne := by
  unfold PIdealDichotomyImpliesTightnessSquareSequentialFanAlephOne
  exact SquareSequence.not_forall_topTightness_fan_sq_eq_aleph_one hS

/-- TBE-OP-1284, negated under `SquareOmegaOne`: no fan with `ℵ₂` spines has a square of
tightness below `ℵ₂`. -/
theorem not_tightnessSquareSequentialFanOmegaTwoLessThanAlephTwo
    (hS : SquareSequence.SquareOmegaOne) :
    ¬ TightnessSquareSequentialFanOmegaTwoLessThanAlephTwo := by
  unfold TightnessSquareSequentialFanOmegaTwoLessThanAlephTwo
  exact SquareSequence.not_exists_topTightness_fan_sq_lt_aleph_two hS

end TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
