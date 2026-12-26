/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Convergence
public import Mathlib.Analysis.Normed.Group.FunctionSeries

/-!
# Small coordinate changes on ℓᵖ sums

Coordinatewise homeomorphisms act on the whole ℓᵖ sum whenever their
displacements have a common ℓᵖ majorant. They need not preserve zero.
Continuity follows by uniform convergence of the series computing the
norm of the displacement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped ENNReal

namespace TopologyByExample.Banach

variable {ι : Type*} {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)]
  {p : ℝ≥0∞} [Fact (1 ≤ p)] {δ : ι → ℝ}

/-- A fixed ℓᵖ majorant upgrades coordinatewise continuity to norm continuity. -/
theorem continuous_lp_of_dominated (hp : p ≠ ∞) {X : Type*} [TopologicalSpace X]
    {f : X → lp E p} (hc : ∀ i, Continuous (fun x ↦ f x i))
    (hδ : Memℓp δ p) (h : ∀ i x, ‖f x i‖ ≤ δ i) : Continuous f := by
  have hp' := toReal_pos_of_ne_top hp
  refine (continuous_lp_iff hp).mpr ⟨hc, ?_⟩
  simp only [lp.norm_eq_tsum_rpow hp']
  refine Continuous.rpow_const (continuous_tsum (fun i ↦ ?_) (hδ.summable hp') ?_)
    (fun _ ↦ Or.inr (by positivity))
  · exact (hc i).norm.rpow_const fun _ ↦ Or.inr hp'.le
  intro i x
  rw [Real.norm_of_nonneg (Real.rpow_nonneg (norm_nonneg _) _)]
  exact Real.rpow_le_rpow (norm_nonneg _) ((h i x).trans (Real.le_norm_self _)) hp'.le

variable (e : ∀ i, E i ≃ₜ E i) (hδ : Memℓp δ p)
  (h : ∀ i x, dist (e i x) x ≤ δ i)

/-- The displacement of an independent change in every coordinate. -/
def lpDisplacement (x : lp E p) : lp E p :=
  ⟨fun i ↦ e i (x i) - x i, hδ.mono fun i ↦ by
    rw [← dist_eq_norm]
    exact h i _⟩

/-- A family of homeomorphisms with ℓᵖ-bounded displacements acts continuously. -/
theorem continuous_lpDisplacement (hp : p ≠ ∞) : Continuous (lpDisplacement e hδ h) := by
  refine continuous_lp_of_dominated hp (fun i ↦ ?_) hδ (fun i x ↦ ?_)
  · have hi : Continuous (fun x : lp E p ↦ x i) :=
      (lp.lipschitzWith_one_eval p i).continuous
    exact ((e i).continuous.comp hi).sub hi
  change ‖e i (x i) - x i‖ ≤ δ i
  rw [← dist_eq_norm]
  exact h _ _

omit [Fact (1 ≤ p)] in
private theorem lpDisplacement_add_apply (x : lp E p) (i : ι) :
    (lpDisplacement e hδ h x + x : lp E p) i = e i (x i) := sub_add_cancel _ _

include h in
/-- The inverse coordinate changes obey the same displacement bound. -/
theorem inverse_displacement_le (i : ι) (x : E i) :
    dist ((e i).symm x) x ≤ δ i := by
  rw [dist_comm]
  simpa only [Homeomorph.apply_symm_apply] using h i ((e i).symm x)

/-- Independent homeomorphisms in all coordinates with an ℓᵖ bound
on their displacements induce an ambient homeomorphism. -/
def lpPerturbation (hp : p ≠ ∞) : lp E p ≃ₜ lp E p where
  toFun x := lpDisplacement e hδ h x + x
  invFun y := lpDisplacement (fun i ↦ (e i).symm) hδ (inverse_displacement_le e h) y + y
  left_inv x := by
    refine lp.ext (funext fun i ↦ ?_)
    rw [lpDisplacement_add_apply, lpDisplacement_add_apply, Homeomorph.symm_apply_apply]
  right_inv y := by
    refine lp.ext (funext fun i ↦ ?_)
    rw [lpDisplacement_add_apply, lpDisplacement_add_apply, Homeomorph.apply_symm_apply]
  continuous_toFun := (continuous_lpDisplacement e hδ h hp).add continuous_id
  continuous_invFun := (continuous_lpDisplacement _ hδ (inverse_displacement_le e h) hp).add
    continuous_id

/-- The induced homeomorphism acts by the given maps in the coordinates. -/
@[simp]
theorem lpPerturbation_apply (hp : p ≠ ∞) (x : lp E p) (i : ι) :
    lpPerturbation e hδ h hp x i = e i (x i) :=
  lpDisplacement_add_apply e hδ h x i

end TopologyByExample.Banach
