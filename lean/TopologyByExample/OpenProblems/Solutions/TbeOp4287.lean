/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.GammaSets.Jordan
public import TopologyByExample.OpenProblems.SelectionAndReals

/-!
# TBE-OP-4287: increasing countable unions of `Ω_Γ` sets of reals

TBE-OP-4287 (Tsaban, *Selection principles and special sets of reals*, Problem 5.2) asks whether
the union of an increasing sequence of subsets of `ℝ`, each with the property `Ω_Γ` (every open
`ω`-cover contains an open `γ`-cover), again has `Ω_Γ`. The answer is yes: this is Jordan's
theorem, in the form proved by Orenshtein and Tsaban (Theorem 2.8), and is recorded as the
solution of the problem in Update 5 of the arXiv version of Tsaban's survey.

The general statement for increasing unions of subspaces of a `T₁` space is
`TopologyByExample.SelectionPrinciples.omegaGamma_of_monotone_of_t1`; here it is applied inside
the subspace `⋃ n, X n` of `ℝ`, after identifying each `X n` with its copy in that subspace.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*, Trans. Amer. Math.
  Soc. 363 (2011), 3621–3637 (arXiv:0906.5136), Theorem 2.8.
* F. Jordan, *There are no hereditary productive γ-spaces*, Topology Appl. 155 (2008),
  1786–1791 (not consulted).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems.SelectionAndReals

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4287

/-- Each `X n` is a continuous surjective image of its copy inside the union. -/
theorem omegaGamma_preimage_val {X : ℕ → Set ℝ} (n : ℕ) (h : OmegaGamma (X n)) :
    OmegaGamma ((Subtype.val : (⋃ k, X k) → ℝ) ⁻¹' X n) :=
  h.of_surjective (f := fun x : X n => ⟨⟨x.val, mem_iUnion_of_mem n x.property⟩, x.property⟩)
    (by fun_prop) fun y => ⟨⟨y.val.val, y.property⟩, rfl⟩

/-- **TBE-OP-4287** (Jordan; Orenshtein–Tsaban, Theorem 2.8): the union of an increasing sequence
of `Ω_Γ` subsets of `ℝ` is `Ω_Γ`. -/
theorem proved : OmegaGammaIncreasingUnion := by
  intro X hmono hX
  have hmono' : Monotone fun n => (Subtype.val : (⋃ k, X k) → ℝ) ⁻¹' X n :=
    fun _ _ h => preimage_mono (monotone_nat_of_le_succ hmono h)
  have hunion : ⋃ n, (Subtype.val : (⋃ k, X k) → ℝ) ⁻¹' X n = univ := by
    rw [← preimage_iUnion, Subtype.coe_preimage_self]
  exact omegaGamma_of_monotone_of_t1 hmono' hunion fun n => omegaGamma_preimage_val n (hX n)

end TopologyByExample.OpenProblems.Solutions.TbeOp4287
