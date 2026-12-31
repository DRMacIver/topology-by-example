/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DyadicCardinalCriteria
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Tactic

/-!
# Polynomial signs on the Cantor cube

A nonzero vector determines a polynomial and hence its signs at a family
of ℵ₁ distinct reals. Changing the sign of the vector changes all but finitely
many bits. A sequence of vectors converging to a nonzero vector gives a
sequence of patterns converging off a finite set of coordinates.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CompactGraph


@[expose] public noncomputable section

open Cardinal

/-- The Cantor cube of weight ℵ₁. -/
abbrev Pattern := OmegaOne → Bool

/-- Closed under pointwise limits outside a countable exception set. -/
def Stable (A : Set Pattern) : Prop :=
  ∀ (u : ℕ → Pattern) (x : Pattern), (∀ n, u n ∈ A) →
    {α | ¬ ∀ᶠ n in atTop, u n α = x α}.Countable → x ∈ A

variable {d : ℕ} {r : OmegaOne → ℝ}

/-- Evaluate the polynomial with the prescribed coefficients. -/
def test (t : ℝ) (x : Fin d → ℝ) := ∑ i, x i * t ^ i.val

private theorem finite_zeros (hr : Injective r) {x : Fin d → ℝ} (hx : ∑ i, |x i| = 1) :
    {α | test (r α) x = 0}.Finite := by
  classical
  let P : Polynomial ℝ := ∑ i, Polynomial.C (x i) * Polynomial.X ^ i.val
  have hn : P ≠ 0 := by
    intro h
    have hz (i : Fin d) : x i = 0 := by
      have hi := congrArg (fun p : Polynomial ℝ ↦ p.coeff i.val) h
      simp only [P, Polynomial.finsetSum_coeff, Polynomial.coeff_C_mul_X_pow,
        Polynomial.coeff_zero] at hi
      rw [Finset.sum_eq_single i] at hi
      · simpa using hi
      · intro j _ hji
        simp [Ne.symm (show j.val ≠ i.val from fun h ↦ hji (Fin.ext h))]
      · simp
    simp [hz] at hx
  refine (P.roots.toFinset.finite_toSet.preimage hr.injOn).subset ?_
  intro α hα
  change test (r α) x = 0 at hα
  simpa [P, Polynomial.mem_roots hn, Polynomial.IsRoot, Polynomial.eval_finsetSum, test]
    using hα

/-- Read the sign of a polynomial at the selected real points. -/
def signs (r : OmegaOne → ℝ) (x : Fin d → ℝ) : Pattern :=
  fun α ↦ decide (0 < test (r α) x)


/-- Negation reverses almost all bits. -/
theorem opposite (hr : Injective r) {x : Fin d → ℝ} (hx : ∑ i, |x i| = 1) :
    {α | signs r x α = signs r (-x) α}.Countable := by
  apply (finite_zeros hr hx).countable.mono
  intro α hα
  have hneg : test (r α) (-x) = -test (r α) x := by simp [test, Finset.sum_neg_distrib]
  change signs r x α = signs r (-x) α at hα
  unfold signs at hα
  rw [hneg] at hα
  change test (r α) x = 0
  by_contra h
  rcases lt_or_gt_of_ne h with hl | hg
  · simp [hl.not_gt, neg_pos.mpr hl] at hα
  · simp [hg, not_lt.mpr (neg_nonpos.mpr hg.le)] at hα

/-- Converging vectors give converging bits except on a countable set. -/
theorem converge (hr : Injective r) {x : Fin d → ℝ} (hx : ∑ i, |x i| = 1)
    {u : ℕ → Fin d → ℝ} (hu : Tendsto u atTop (𝓝 x)) :
    {α | ¬ ∀ᶠ n in atTop, signs r (u n) α = signs r x α}.Countable := by
  apply (finite_zeros hr hx).countable.mono
  intro α hα
  change test (r α) x = 0
  by_contra h
  have ht : Continuous (test (d := d) (r α)) := by unfold test; fun_prop
  have he := (ht.tendsto x).comp hu
  rcases lt_or_gt_of_ne h with hl | hg
  · exact hα ((he.eventually (gt_mem_nhds hl)).mono fun n hn ↦ by
      change test (r α) (u n) < 0 at hn
      simp [signs, hl.not_gt, hn.not_gt])
  · exact hα ((he.eventually (lt_mem_nhds hg)).mono fun n hn ↦ by
      change 0 < test (r α) (u n) at hn
      simp [signs, hg, hn])

end

end TopologyByExample.OpenProblems.Resolved.CompactGraph
