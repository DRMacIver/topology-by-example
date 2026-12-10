/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2446.Main
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# TBE-OP-2446: `F_σ` characterized subgroups of the circle are countable

For `u : ℕ → ℤ` with infinitely many nonzero terms, if the characterized subgroup
`t_u(𝕋) = {z ∈ 𝕋 | z ^ (u n) → 1}` is an `F_σ`-subset of the circle then it is countable.

The circle `Circle` is identified with the additive circle `ℝ / ℤ` by the homeomorphism
`x ↦ exp(2πix)`, which carries `n • x` to `z ^ n`; the statement for the additive circle is
`TopologyByExample.CharacterizedFSigma.charSet_countable`.

The question is Question 4.4 of D. Dikranjan and D. Impieri, *Questions on the Borel complexity
of characterized subgroups*, arXiv:1309.6228. The answer also follows from P. Leonetti,
*Complexity and Polishability of characterized subgroups on the unit circle*,
arXiv:2608.23801 (2026, preprint), Theorem 2.19 and the remark after it. The argument
formalized here (a Baire-category argument in the complete metric
`N(x) = max(‖x‖, sup_n ‖u n • x‖)` followed by a block-sum construction) was proposed by an AI
model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents
and by Lean. Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2446

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.SpmAndArxivSurveys
open TopologyByExample.CharacterizedFSigma

/-- An `F_σ` characterized subgroup `t_u(𝕋)` of the circle, for `u` not eventually zero, is
countable. -/
theorem proved : DikranjanImpieriFSigmaCharacterizedSubgroupCircleCountable := by
  intro u hu ⟨F, hF, hA⟩
  set A := {z : Circle | Tendsto (fun n => z ^ (u n)) atTop (𝓝 1)} with hAdef
  let e : UnitAddCircle ≃ₜ Circle := AddCircle.homeomorphCircle one_ne_zero
  have he : ∀ x, e x = AddCircle.toCircle x := AddCircle.homeomorphCircle_apply _
  have hpre : charSet u = e ⁻¹' A := by
    ext x
    change Tendsto (fun n => u n • x) atTop (𝓝 0) ↔ Tendsto (fun n => e x ^ (u n)) atTop (𝓝 1)
    have hcomp : (fun n => e x ^ (u n)) = e ∘ fun n => u n • x := by
      funext n
      simp [he, AddCircle.toCircle_zsmul]
    have h1 : (1 : Circle) = e 0 := by simp [he]
    rw [hcomp, h1]
    exact e.isInducing.tendsto_nhds_iff
  have hH : charSet u = ⋃ m, e ⁻¹' F m := by rw [hpre, hA, preimage_iUnion]
  have hc := charSet_countable hu (fun m => (hF m).preimage e.continuous) hH
  rw [hpre] at hc
  simpa [e.surjective.image_preimage] using hc.image e

end TopologyByExample.OpenProblems.Solutions.TbeOp2446
