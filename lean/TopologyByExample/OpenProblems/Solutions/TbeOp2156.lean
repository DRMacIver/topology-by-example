/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.OpenProblems.Solutions.TbeOp2156.Weights
import TopologyByExample.OpenProblems.Solutions.TbeOp2156.Blocks

/-!
# The mutual continuous images of a cubic Bernoulli measure

Problem TBE-OP-2156 (R. D. Mauldin, *Problems in topology arising from analysis*, Open
Problems in Topology, Ch. 32, Problem 1.7, the continuous-image class) asks, for the root
`r ∈ (0, 1)` of `r³ + r² - 1 = 0`, whether the parameters `s ∈ [0, 1]` for which the Bernoulli
measures `μ(r)` and `μ(s)` on `{0, 1}^ℕ` are continuous images of each other are exactly
`r, 1 - r, r², 1 - r²`. They are. Complementing bits and coding pairs of bits realise the four
values. Conversely, a continuous image gives `s = P(r)` and `r = Q(s)` for integer polynomials
with `P(0), P(1), Q(0), Q(1) ∈ {0, 1}`, so `s` and `1 - s` are units of `ℤ[r]`, in which `r`
and `1 - r = r⁵` are units. Using the two nonreal conjugates of `r`, both units have norm `1`;
a bound on the trace of `s` and a reduction modulo `5` leave only the four listed values.

Niklasch's *Family Portraits of Exceptional Units* (1995), §3, gives another route to the
upper bound through the twelve exceptional units of the cubic field of discriminant −23.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set
open TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2156

/-- The Bernoulli parameter satisfying the cubic has precisely four mutually attainable biases. -/
theorem proved : MauldinCantorMeasureContEquivClassPlasticRoot := by
  intro r hr hr' he
  have hr₂ : r ^ 2 < 1 := by nlinarith [mul_pos hr (sub_pos.mpr hr')]
  have eqn : 1 - r ^ 2 * (1 - r ^ 2) = r := by linear_combination (r - 1) * he
  have fromSquare : BernoulliContinuousImage r (r ^ 2) := by
    exact (congrArg (fun x => BernoulliContinuousImage x (r ^ 2)) eqn).mp (image_mixed _)
  have inverseCompl (x : ℝ) : BernoulliContinuousImage x (1 - x) := by
    simpa using image_complement (1 - x)
  ext s
  simp only [mem_ofPred_eq, mem_insert_iff, mem_singleton_iff]
  constructor
  · rintro ⟨hs, hs', h₁, h₂⟩
    exact classify_images hr hr' he hs hs' h₁ h₂
  · rintro (rfl | rfl | rfl | rfl)
    · exact ⟨hr.le, hr'.le, image_self _, image_self _⟩
    · exact ⟨by linarith, by linarith, inverseCompl r, image_complement r⟩
    · exact ⟨sq_nonneg r, hr₂.le, fromSquare, image_square r⟩
    · exact ⟨by linarith, by nlinarith [sq_nonneg r], image_trans fromSquare (inverseCompl _),
        image_trans (image_complement _) (image_square r)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2156
