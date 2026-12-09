/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1173.Properties

/-!
# The plane motion group is sequentially complete and not compact

We add two properties of the plane motion group `PlaneMotion = ℂ ⋊ 𝕋` to those already
recorded for it:

* it is sequentially complete in the sense of
  `RecentProgress3Part1.IsSequentiallyCompleteGroup` (`isSequentiallyCompleteGroup`): every
  two-sided Cauchy sequence converges. Already the left Cauchy condition suffices: the left
  quotient `(s m)⁻¹ * s n` has translation part `(s m).r⁻¹ * ((s n).z - (s m).z)` and rotation
  part `(s m).r⁻¹ * (s n).r`, so both coordinate sequences are Cauchy, and `ℂ` and the circle
  are complete;
* it is not compact (`not_compactSpace`): the translation part is continuous and unbounded.

Both facts are standard (the group is a Lie group, hence complete, and it is not compact); the
short proofs here are ours.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion

open Topology Filter Set TopologyByExample.OpenProblems

/-- The translation part of a left quotient `g⁻¹ * h`. -/
lemma inv_mul_z (g h : PlaneMotion) : (g⁻¹ * h).z = ((g.r : ℂ))⁻¹ * (h.z - g.z) := by
  simp only [mul_z, inv_z, inv_r, Circle.coe_inv]
  ring

/-- The rotation part of a left quotient `g⁻¹ * h`. -/
lemma inv_mul_r (g h : PlaneMotion) : (g⁻¹ * h).r = g.r⁻¹ * h.r := rfl

/-- The plane motion group `ℂ ⋊ 𝕋` is sequentially complete: every two-sided Cauchy sequence
converges. -/
theorem isSequentiallyCompleteGroup :
    RecentProgress3Part1.IsSequentiallyCompleteGroup PlaneMotion := by
  refine ⟨inferInstance, inferInstance, fun s hs ↦ ?_⟩
  have hz : CauchySeq fun n ↦ (s n).z := by
    refine Metric.cauchySeq_iff.2 fun ε hε ↦ ?_
    obtain ⟨N, hN⟩ := hs {g | ‖g.z‖ < ε} (isOpen_lt (by fun_prop) continuous_const)
      (by simpa using hε)
    refine ⟨N, fun m hm n hn ↦ ?_⟩
    have h := (hN n hn m hm).1
    simp only [mem_ofPred_eq, inv_mul_z, norm_mul, norm_inv, Circle.norm_coe, inv_one,
      one_mul] at h
    rwa [dist_eq_norm]
  have hr : CauchySeq fun n ↦ (s n).r := by
    refine Metric.cauchySeq_iff.2 fun ε hε ↦ ?_
    obtain ⟨N, hN⟩ := hs {g | ‖(g.r : ℂ) - 1‖ < ε}
      (isOpen_lt (by fun_prop) continuous_const) (by simpa using hε)
    refine ⟨N, fun m hm n hn ↦ ?_⟩
    have h := (hN n hn m hm).1
    simp only [mem_ofPred_eq, inv_mul_r, Circle.coe_mul, Circle.coe_inv] at h
    have hne := coe_r_ne_zero (s n)
    have : ((s n).r : ℂ)⁻¹ * (s m).r - 1 = ((s n).r : ℂ)⁻¹ * ((s m).r - (s n).r) := by
      field_simp
    rw [this, norm_mul, norm_inv, Circle.norm_coe, inv_one, one_mul] at h
    change dist ((s m).r : ℂ) ((s n).r : ℂ) < ε
    rwa [dist_eq_norm]
  obtain ⟨z₀, hz₀⟩ := cauchySeq_tendsto_of_complete hz
  obtain ⟨r₀, hr₀⟩ := cauchySeq_tendsto_of_complete hr
  exact ⟨⟨z₀, r₀⟩, (homeomorphProd.symm.continuous.tendsto (z₀, r₀)).comp (hz₀.prodMk_nhds hr₀)⟩

/-- The plane motion group `ℂ ⋊ 𝕋` is not compact. -/
theorem not_compactSpace : ¬ CompactSpace PlaneMotion := by
  intro h
  obtain ⟨C, hC⟩ := isBounded_iff_forall_norm_le.1
    (isCompact_range continuous_z).isBounded
  have := hC _ (mem_range_self (trans ((|C| + 1 : ℝ) : ℂ)))
  rw [trans_z, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)] at this
  linarith [le_abs_self C]

end TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion
