/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0644.Hemicompact

/-!
# Homeomorphic pointwise function spaces with nonhomeomorphic weak duals

This gives a negative answer to Tkachuk, Vol. 4, Open Problem 4.2.22 (Arhangel'skii
and Choban, 1989). The two spaces differ by an extra sequence converging to the
distinguished point. Permuting the block aggregates gives the homeomorphism of
function spaces. Hemicompactness distinguishes the duals. In the dual of the second space,
shrinking finite sums of evaluations along the extra sequence escape any proposed
countable compact exhaustion.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section
noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0644

open Filter Set Topology OpenProblems OpenProblems.TkachukCpVol4

open Pt

private abbrev Y := Pt ℕ
private abbrev CY := CpSpace Y
private abbrev DualY := LpSpace Y

private def scale (k : ℕ) : ℝ := 1 / (k + 1 : ℝ)
private def weight (i : ℕ) : ℝ := (1 / 2 : ℝ) ^ i

private theorem scale_pos (k : ℕ) : 0 < scale k := by
  unfold scale
  positivity

private theorem weight_pos (i : ℕ) : 0 < weight i := by
  unfold weight
  positivity

private theorem weight_bound (m : ℕ) : ∑ i ∈ Finset.range m, weight i ≤ 2 := by
  unfold weight
  linarith [geom_sum_mul_neg (1 / 2 : ℝ) m, show 0 < (1 / 2 : ℝ) ^ m from weight_pos m]

private def partialSum (k m : ℕ) : DualY := by
  let F (f : CY) := scale k * ∑ i ∈ Finset.range m, weight i * f.val (extra i)
  refine ⟨⟨F, ?_⟩, ?_, ?_⟩
  · exact continuous_const.mul (continuous_finsetSum _ fun i _ =>
      continuous_const.mul (continuous_at_point (extra i)))
  · intro f g
    simp only [F, mul_add, Finset.sum_add_distrib]
  · intro r f
    simp only [F]
    rw [mul_left_comm r, Finset.mul_sum _ _ r]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    ring

private theorem partial_spike {i m : ℕ} (k : ℕ) (hi : i < m) :
    ev (partialSum k m) (spike (extra i)) = scale k * weight i := by
  change scale k * (∑ j ∈ Finset.range m, weight j * (spike (extra i)).val (extra j)) = _
  rw [Finset.sum_eq_single_of_mem i (Finset.mem_range.mpr hi)]
  · rw [spike_self (by simp), mul_one]
  · intro j _ hji
    rw [spike_other (by simpa using hji.symm), mul_zero]

/-- The values on infinitely many point indicators cannot all have the prescribed
nonzero coefficients. Rescaled indicators still tend to zero pointwise. -/
private theorem missing (k : ℕ) (L : DualY) :
    ¬ ∀ i : ℕ, ev L (spike (extra i)) = scale k * weight i := by
  intro h
  let r (i : ℕ) := (scale k * weight i)⁻¹
  let g (i : ℕ) : CY := step (const 0) (r i) (spike (extra i))
  have hg : Tendsto g atTop (𝓝 (const 0)) := by
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro x
    apply tendsto_nhds_of_eventually_eq
    have hx : ∀ᶠ i in atTop, extra i ≠ x := by
      cases x with
      | extra b =>
        filter_upwards [eventually_gt_atTop b] with i hi
        simpa using hi.ne'
      | _ => exact Eventually.of_forall fun _ => by simp
    filter_upwards [hx] with i hi
    change (0 : ℝ) + r i * (spike (extra i)).val x = 0
    rw [spike_other hi, mul_zero, add_zero]
  have ht : Tendsto (fun i => ev L (g i)) atTop (𝓝 (ev L (const 0))) :=
    (L.val.property.tendsto _).comp hg
  have he (i : ℕ) : ev L (g i) = ev L (const 0) + 1 := by
    unfold g r
    rw [ev_step, h i, inv_mul_cancel₀ (mul_pos (scale_pos k) (weight_pos i)).ne']
  have hfalse := tendsto_nhds_unique ht
    (tendsto_nhds_of_eventually_eq (Eventually.of_forall he))
  linarith

private theorem escape {H : Set DualY} (hH : IsCompact H) (k : ℕ) :
    ∃ m, partialSum k m ∉ H := by
  by_contra! hn
  let S (i : ℕ) := {L : DualY | ev L (spike (extra i)) = scale k * weight i}
  have hc (i) : IsClosed (S i) := isClosed_eq (continuous_ev _) continuous_const
  have hf (F : Finset ℕ) : (H ∩ ⋂ i ∈ F, S i).Nonempty := by
    refine ⟨partialSum k (F.sup id + 1), hn _, mem_iInter₂.mpr fun i hi => ?_⟩
    exact partial_spike k (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi))
  obtain ⟨L, _, hL⟩ := hH.inter_iInter_nonempty S hc hf
  exact missing k L (mem_iInter.mp hL)

private theorem tends_to_zero (m : ℕ → ℕ) :
    Tendsto (fun k => partialSum k (m k)) atTop (𝓝 (partialSum 0 0)) := by
  apply tendsto_into_dual
  intro f
  have ht := (extra_tendsto f.property).abs
  rw [Nat.cofinite_eq_atTop] at ht
  obtain ⟨M, hM⟩ := ht.bddAbove_range
  have hb (i : ℕ) : |f.val (extra i)| ≤ M := hM (mem_range_self i)
  have hM₀ : 0 ≤ M := (abs_nonneg _).trans (hb 0)
  have hzero : ev (partialSum 0 0) f = 0 := by
    change scale 0 * (∑ i ∈ Finset.range 0, weight i * f.val (extra i)) = _
    simp
  rw [hzero]
  have hscale : Tendsto scale atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  have hprod : Tendsto (fun k => scale k * (2 * M)) atTop (𝓝 0) := by
    simpa only [zero_mul] using hscale.mul (tendsto_const_nhds (x := 2 * M))
  refine squeeze_zero_norm (fun k => ?_) hprod
  change ‖scale k * (∑ i ∈ Finset.range (m k), weight i * f.val (extra i))‖ ≤ _
  rw [Real.norm_eq_abs, abs_mul, abs_of_pos (scale_pos k)]
  apply mul_le_mul_of_nonneg_left _ (scale_pos k).le
  calc
    _ ≤ ∑ i ∈ Finset.range (m k), |weight i * f.val (extra i)| :=
      Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i ∈ Finset.range (m k), weight i * M := by
      apply Finset.sum_le_sum
      intro i _
      rw [abs_mul, abs_of_pos (weight_pos i)]
      exact mul_le_mul_of_nonneg_left (hb i) (weight_pos i).le
    _ ≤ 2 * M := by
      rw [← Finset.sum_mul]
      exact mul_le_mul_of_nonneg_right (weight_bound _) hM₀

/-- The dual of the second space has no countable cofinal family of compact sets. -/
theorem second_not_hemicompact : ¬ IsHemicompact (LpSpace (Pt ℕ)) := by
  rintro ⟨H, hH, hcover⟩
  choose m hm using fun k => escape (hH k) k
  obtain ⟨k, hk⟩ := hcover _ (tends_to_zero m).isCompact_insert_range
  exact hm k (hk (mem_insert_of_mem _ (mem_range_self k)))

private theorem transfer {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]
    (e : X ≃ₜ Z) (h : IsHemicompact X) : IsHemicompact Z := by
  obtain ⟨K, hK, hc⟩ := h
  refine ⟨fun n => e '' K n, fun n => (hK n).image e.continuous, ?_⟩
  intro H hH
  obtain ⟨n, hn⟩ := hc _ (e.isCompact_preimage.mpr hH)
  refine ⟨n, fun x hx => ⟨e.symm x, hn ?_, e.apply_symm_apply x⟩⟩
  simpa only [mem_preimage, e.apply_symm_apply] using hx

/-- TBE-OP-0644. Homeomorphism of the pointwise function spaces does not suffice for
homeomorphism of their continuous linear duals endowed with pointwise convergence. -/
theorem not_cp_homeo_implies_lp_homeo : ¬ CpHomeoImpliesLpHomeo := by
  intro h
  obtain ⟨e⟩ := h (Pt Empty) (Pt ℕ) inferInstance inferInstance cp_equivalent
  exact second_not_hemicompact (transfer e first_hemicompact)

end TopologyByExample.OpenProblems.Solutions.TbeOp0644
