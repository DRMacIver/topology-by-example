/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveTangents
public import Mathlib.Analysis.Analytic.IteratedFDeriv

/-!
# Zero derivatives of a real analytic function

If the first nonzero derivative is of positive order, a scalar
component of the preceding derivative is a regular equation. Where
all positive derivatives vanish the function is locally constant.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open scoped ContDiff

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {g : E → ℝ} {x : E}

/-- A nonzero higher derivative detects a regular equation on the
zero set of the preceding derivative. -/
theorem jet_equation (hg : ContDiffAt ℝ ω g x) {n : ℕ}
    (hd : iteratedFDeriv ℝ (n + 1) g x ≠ 0) :
    ∃ a : E → ℝ, ContDiffAt ℝ ω a x ∧
      (∀ y, iteratedFDeriv ℝ n g y = 0 → a y = 0) ∧ fderiv ℝ a x ≠ 0 := by
  have h : ∃ v, iteratedFDeriv ℝ (n + 1) g x v ≠ 0 := by
    by_contra! hn
    exact hd (ContinuousMultilinearMap.ext hn)
  obtain ⟨v, hv⟩ := h
  let e := ContinuousMultilinearMap.apply ℝ (fun _ : Fin n ↦ E) ℝ (Fin.tail v)
  have ha : ContDiffAt ℝ ω (iteratedFDeriv ℝ n g) x :=
    hg.iteratedFDeriv_right (by simp)
  refine ⟨e ∘ iteratedFDeriv ℝ n g, e.contDiff.contDiffAt.comp x ha, ?_, ?_⟩
  · intro y hy
    rw [Function.comp_apply, hy, map_zero]
  intro hn
  rw [fderiv_comp x e.differentiableAt (ha.differentiableAt (by simp)), e.fderiv] at hn
  exact hv (DFunLike.congr_fun hn (v 0))

/-- Analyticity rules out a nonconstant flat germ. -/
theorem locally_constant (hg : ContDiffAt ℝ ω g x)
    (hd : ∀ n : ℕ, iteratedFDeriv ℝ (n + 1) g x = 0) :
    ∀ᶠ y in 𝓝 x, g y = g x := by
  obtain ⟨p, r, hp⟩ := hg.analyticAt
  have hz (n : ℕ) (v : E) : p (n + 1) (fun _ ↦ v) = 0 := by
    have he := hp.iteratedFDeriv_eq_sum_of_completeSpace (fun _ : Fin (n + 1) ↦ v)
    rw [hd, zero_apply, Finset.sum_const,
      Finset.card_univ, nsmul_eq_mul] at he
    exact (mul_eq_zero.mp he.symm).resolve_left (by positivity)
  filter_upwards [hp.eventually_hasSum_sub] with y hy
  have hu : HasSum (fun n : ℕ ↦ p n (fun _ ↦ y - x)) (p 0 (fun _ ↦ y - x)) := by
    apply hasSum_single 0
    rintro (_ | n) hn
    · exact (hn rfl).elim
    exact hz n _
  exact (hy.unique hu).trans (hp.coeff_zero _)

end TopologyByExample.JonesAdditive
