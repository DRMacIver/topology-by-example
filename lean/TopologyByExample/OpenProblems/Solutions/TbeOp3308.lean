/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Solutions.TbeOp3308.Coding

/-!
# TBE-OP-3308: an arithmetic sequence whose characterized subgroup of the circle is not `G_{δσ}`

We prove `SpmAndArxivSurveys.DikranjanImpieriArithmeticCharacterizedCircleNotGDeltaSigma`:
there is a strictly increasing sequence `u` of positive integers with `u n ∣ u (n + 1)` such
that the characterized subgroup `t_u(𝕋) = {z | z ^ u n → 1}` of the circle is not a countable
union of `G_δ` sets. The witness is `u n = 2 ^ (n (n + 3))`. The continuous map `toCircle` from
the Cantor space `ℕ → Bool` to the circle pulls `t_u(𝕋)` back to the set of `0`–`1` matrices
with finite rows, which is not `G_{δσ}`; a `G_{δσ}` decomposition of `t_u(𝕋)` would pull back
to one of that set.

*Source.* The question is D. Dikranjan and D. Impieri, *Questions on the Borel complexity of
characterized subgroups*, arXiv:1309.6228, Question 4.2 (b) (p. 12). The answer (yes) also
follows from P. Leonetti, *Complexity and Polishability of characterized subgroups on the unit
circle*, arXiv:2608.23801 (2026, preprint), Theorem 2.19 and Remark 3.11; that proof is not the
one used here. The argument formalized here (coding the set of `0`–`1` matrices with finite rows
into the circle, plus a Baire-category proof that this set is not `G_{δσ}`) was proposed by an
AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the
agents and by Lean. Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.FiniteRowsCoding

/-- The characterized subgroup of `useq` in the circle is not a countable union of `G_δ`
sets. -/
theorem not_gDeltaSigma_useq (G : ℕ → Set Circle) (hG : ∀ n, IsGδ (G n)) :
    {z : Circle | Tendsto (fun n => z ^ useq n) atTop (𝓝 1)} ≠ ⋃ n, G n := by
  intro hT
  refine finiteRows_ne_iUnion_isGδ (fun n => toCircle ⁻¹' G n)
    (fun n => (hG n).preimage continuous_toCircle) ?_
  rw [← preimage_iUnion, ← hT]
  ext x
  exact (tendsto_toCircle_pow_iff x).symm

end TopologyByExample.FiniteRowsCoding

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3308

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.SpmAndArxivSurveys
open TopologyByExample.FiniteRowsCoding

/-- There is an arithmetic sequence `u` (strictly increasing, positive, `u n ∣ u (n + 1)`) whose
characterized subgroup of the circle is not `G_{δσ}`. -/
theorem proved : DikranjanImpieriArithmeticCharacterizedCircleNotGDeltaSigma :=
  ⟨useq, useq_strictMono, fun n => ⟨useq_pos n, useq_dvd_succ n⟩,
    fun ⟨G, hG, hT⟩ => not_gDeltaSigma_useq G hG hT⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3308
