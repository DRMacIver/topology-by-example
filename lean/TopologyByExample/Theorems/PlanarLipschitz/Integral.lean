/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Thirds
public import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.Tactic.Linarith

/-!
# An integral test for errors in a distance bound

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory

variable {E : ℝ → ℝ}

/-- Condensation at powers of one third. Only the direction from a
finite sum to a finite integral is needed. -/
theorem integrable_of_thirds (hm : MonotoneOn E (Ioc 0 1))
    (he : ∀ t ∈ Ioc 0 1, 0 < E t)
    (hs : Summable fun i ↦ third i ^ 2 / E (third i)) :
    IntegrableOn (fun t ↦ t / E t) (Ioc 0 1) := by
  let S i := Icc (third (i + 1)) (third i)
  have hp (i) : third i ∈ Ioc 0 1 := ⟨third_pos i, third_le i⟩
  have hsub (i) : S i ⊆ Ioc 0 1 :=
    fun _ ht ↦ ⟨(third_pos _).trans_le ht.1, ht.2.trans (third_le _)⟩
  have hi (i) : IntegrableOn (fun t ↦ t / E t) (S i) := by
    have hanti : AntitoneOn (fun t ↦ (E t)⁻¹) (S i) :=
      fun _ hx _ hy hxy ↦ inv_anti₀ (he _ (hsub i hx)) (hm (hsub i hx) (hsub i hy) hxy)
    have hint : IntegrableOn (fun t ↦ (E t)⁻¹) (S i) :=
      hanti.integrableOn_isCompact isCompact_Icc
    simp only [div_eq_mul_inv]
    refine Integrable.bdd_mul (c := 1) hint measurable_id.aestronglyMeasurable ?_
    filter_upwards [ae_restrict_mem (s := S i) measurableSet_Icc] with t ht
    simpa [Real.norm_of_nonneg (hsub i ht).1.le] using (hsub i ht).2
  refine IntegrableOn.mono_set (integrableOn_iUnion_of_summable_integral_norm hi ?_) third_cover
  have hsum := (summable_nat_add_iff 1).mpr hs
  refine (hsum.mul_left 6).of_nonneg_of_le
    (fun i ↦ integral_nonneg fun _ ↦ norm_nonneg _) fun i ↦ ?_
  have hb (t) (ht : t ∈ S i) : ‖‖t / E t‖‖ ≤ third i / E (third (i + 1)) := by
    rw [norm_norm, Real.norm_of_nonneg (div_pos (hsub i ht).1 (he _ (hsub i ht))).le]
    exact div_le_div₀ (third_pos _).le ht.2 (he _ (hp _)) (hm (hp _) (hsub i ht) ht.1)
  refine (le_abs_self _).trans ((norm_setIntegral_le_of_norm_le_const
    (μ := volume) isCompact_Icc.measure_lt_top hb).trans ?_)
  have hle : third (i + 1) ≤ third i := by linarith [third_step i, third_pos (i + 1)]
  rw [Real.volume_real_Icc_of_le hle, div_mul_eq_mul_div, ← mul_div_assoc]
  refine div_le_div_of_nonneg_right ?_ (he _ (hp _)).le
  rw [← third_step i]
  linarith

end TopologyByExample.PlanarLipschitz
