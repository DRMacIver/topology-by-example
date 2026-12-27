/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathAmenability.Mean
public import TopologyByExample.Theorems.PathAmenability.Variation

/-!
# Weighted samples as approximate means

If a change of sample almost implements a translation, the discrepancy in averages
is controlled by two errors. The first comes from the pointwise approximation and
the second from the change of density.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology MeasureTheory

namespace TopologyByExample.PathAmenability

noncomputable section

variable {Ω : Type} [TopologicalSpace Ω] [MeasurableSpace Ω] [BorelSpace Ω]
  [CompactSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]

namespace Weight

variable (u : Weight μ) {G : Type} [Group G] [TopologicalSpace G]
  (s : Ω → G) (hs : ∀ F : G → ℝ, Measurable (F ∘ s))

include hs in
private theorem integrable_sample (f : Test G) :
    Integrable (fun x ↦ u.root x ^ 2 * f.val (s x)) μ := by
  obtain ⟨M, hM⟩ := f.property.2
  exact u.integrable (hs _) (fun _ ↦ hM _)

/-- Take an average over a sample drawn from the probability density `u.root²`. -/
def average : Average G where
  app f := u.eval (f.val ∘ s)
  add f g h he := by
    simp only [eval, Function.comp_apply, he, mul_add]
    exact integral_add (u.integrable_sample s hs f) (u.integrable_sample s hs g)
  smul c f h he := by
    simp only [eval, Function.comp_apply, he, mul_left_comm _ c]
    exact integral_const_mul _ _
  pos f hf := integral_nonneg fun _ ↦ mul_nonneg (sq_nonneg _) (hf _)
  one f hf := by simp only [eval, Function.comp_apply, hf, mul_one, u.mass]
  bound _ _ hM := u.eval_le fun _ ↦ hM _

/-- Quantitative comparison after a measure-preserving change of sample. The parameter
`t` can be chosen small, then the squared error `D` made small compared with `t`. -/
theorem compare {σ : Ω → Ω} (hc : Continuous σ) (hσ : MeasurePreserving σ μ μ)
    (f h : Test G) {M d D t : ℝ} (hM : 0 ≤ M) (ht : 0 < t)
    (h1 : ∀ x, |f.val x| ≤ M) (h2 : ∀ x, |h.val x| ≤ M)
    (hd : ∀ x, u.root x ≠ 0 → |h.val (s x) - f.val (s (σ x))| ≤ d)
    (hD : (∫ x, (u.root x - u.root (σ x)) ^ 2 ∂μ) ≤ D) :
    |(u.average s hs).app h - (u.average s hs).app f| ≤ d + (D + 2 * t ^ 2) * M / t := by
  let F := f.val ∘ s
  have hF := hs f.val
  have hg : Measurable (F ∘ σ) := hF.comp hσ.measurable
  have hg' (x) : |(F ∘ σ) x| ≤ M := h1 _
  have ha : |u.eval (h.val ∘ s) - u.eval (F ∘ σ)| ≤ d :=
    u.eval_diff (hs h.val) hg (fun _ ↦ h2 _) hg' hd
  have he : (u.shift hc hσ).eval (F ∘ σ) = u.eval F :=
    integral_preserving hσ ((u.cont.pow 2).measurable.mul hF)
  change |u.eval (h.val ∘ s) - u.eval F| ≤ _
  refine (abs_sub_le _ (u.eval (F ∘ σ)) _).trans (add_le_add ha ?_)
  rw [← he, le_div_iff₀ ht, mul_comm _ t]
  exact (u.variation (u.shift hc hσ) hg hg' ht.le).trans
    (mul_le_mul_of_nonneg_right (add_le_add_left hD _) hM)

end Weight

end

end TopologyByExample.PathAmenability
