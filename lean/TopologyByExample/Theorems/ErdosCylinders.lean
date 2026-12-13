/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClopenPiBaseObstruction
public import Mathlib.Analysis.InnerProductSpace.Continuous
public import Mathlib.Analysis.InnerProductSpace.l2Space

/-!
# Clopen cylinders in complete Erdős space

Near a point of almost maximal norm, finitely many rational coordinates
control Hilbert distance. Conversely, in any clopen neighbourhood we can
increase the norm a little while staying near its centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Filter Topology TopologicalSpace
open scoped lp InnerProductSpace

namespace TopologyByExample.CompleteErdosSpace

private theorem cylinder (x : CompleteErdosSpace) {δ : ℝ} (hd : 0 < δ) :
    ∃ W : Set CompleteErdosSpace, IsClopen W ∧ x ∈ W ∧
      ∀ y ∈ W, ‖y.val‖ ^ 2 ≤ ‖x.val‖ ^ 2 + δ ^ 2 / 16 → dist y x < δ := by
  obtain ⟨n, hn⟩ := (Metric.tendsto_atTop.mp (tendsto_truncate x)) (δ / 4) (by positivity)
  let b := (truncate n x).val
  have hb : ‖x.val - b‖ < δ / 4 := by
    rw [← dist_eq_norm, dist_comm]
    exact hn n le_rfl
  let s := Finset.range n
  let f (v : s → ℚ) := ‖x.val‖ ^ 2 + δ ^ 2 / 16 -
    2 * inner ℝ (finiteVector s v) b + ‖b‖ ^ 2
  have hf : Continuous f := by
    unfold f
    exact (continuous_const.sub (continuous_const.mul
      ((continuous_finiteVector s).inner continuous_const))).add continuous_const
  have he (y : CompleteErdosSpace) : f (finiteCoordinates s y) =
      ‖x.val‖ ^ 2 + δ ^ 2 / 16 - 2 * inner ℝ y.val b + ‖b‖ ^ 2 := by
    have heq : inner ℝ (finiteVector s (finiteCoordinates s y)) b = inner ℝ y.val b := by
      rw [finiteVector_finiteCoordinates]
      change inner ℝ (truncate n y).val (∑ i ∈ Finset.range n, lp.single 2 i (x.val i)) =
        inner ℝ y.val (∑ i ∈ Finset.range n, lp.single 2 i (x.val i))
      simp only [inner_sum, lp.inner_single_right]
      refine Finset.sum_congr rfl fun i hi ↦ ?_
      rw [truncate_apply, ite_eq_left (Finset.mem_range.mp hi)]
    unfold f
    rw [heq]
  have hx : f (finiteCoordinates s x) < (δ / 2) ^ 2 := by
    rw [he]
    nlinarith [norm_sub_sq_real x.val b, norm_nonneg (x.val - b)]
  have : CompletelyRegularSpace ℚ := inferInstance
  have : CompletelyRegularSpace (s → ℚ) := inferInstance
  have : Countable (s → ℚ) := inferInstance
  have : ZeroDimensionalSpace (s → ℚ) := inferInstance
  obtain ⟨U, hU, hxU, hsub⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_lt hf (continuous_const (y := (δ / 2) ^ 2))) (x := finiteCoordinates s x) hx
  refine ⟨finiteCoordinates s ⁻¹' U, hU.preimage (continuous_finiteCoordinates s), hxU, ?_⟩
  intro y hy hy'
  have ht : f (finiteCoordinates s y) < (δ / 2) ^ 2 := hsub hy
  rw [he] at ht
  have hly : ‖y.val - b‖ < δ / 2 := by
    nlinarith [norm_sub_sq_real y.val b, norm_nonneg (y.val - b)]
  change dist y.val x.val < δ
  refine (dist_triangle y.val b x.val).trans_lt ?_
  rw [dist_comm b x.val, dist_eq_norm, dist_eq_norm]
  linarith

/-- A bounded subset meets a clopen refinement in a nonempty set of arbitrarily
small diameter. -/
theorem exists_clopen_small_diam {A V : Set CompleteErdosSpace}
    (hb : ∃ M : ℝ, ∀ x ∈ A, ‖x.val‖ ≤ M) (hv : IsClopen V) (hne : (A ∩ V).Nonempty)
    {ε : ℝ} (he : 0 < ε) :
    ∃ W : Set CompleteErdosSpace, IsClopen W ∧ W ⊆ V ∧ (A ∩ W).Nonempty ∧
      ∀ x ∈ A ∩ W, ∀ y ∈ A ∩ W, dist x y < ε := by
  let S := (fun x : CompleteErdosSpace ↦ ‖x.val‖ ^ 2) '' (A ∩ V)
  obtain ⟨M, hM⟩ := hb
  have hb' : BddAbove S := by
    refine ⟨M ^ 2, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    exact pow_le_pow_left₀ (norm_nonneg _) (hM x hx.1) _
  obtain ⟨_, ⟨x, hx, rfl⟩, hsup⟩ := exists_lt_of_lt_csSup (show S.Nonempty from hne.image _)
    (sub_lt_self (sSup S) (show 0 < (ε / 2) ^ 2 / 16 by positivity))
  obtain ⟨U, hU, hxU, hu⟩ := cylinder x (show 0 < ε / 2 by positivity)
  refine ⟨V ∩ U, hv.inter hU, inter_subset_left, ⟨x, hx.1, hx.2, hxU⟩, ?_⟩
  have near (z : CompleteErdosSpace) (hz : z ∈ A ∩ (V ∩ U)) : dist z x < ε / 2 := by
    have hz' : ‖z.val‖ ^ 2 ≤ sSup S := le_csSup hb' ⟨z, ⟨hz.1, hz.2.1⟩, rfl⟩
    exact hu z hz.2.2 (by linarith)
  intro z hz y hy
  exact (dist_triangle z x y).trans_lt (by rw [dist_comm x y]; linarith [near z hz, near y hy])

/-- A uniform gain in norm near the centre is possible inside every clopen
neighbourhood, however small. -/
theorem exists_growth (x : CompleteErdosSpace) {δ : ℝ} (hd : 0 < δ) :
    ∃ r : ℝ, ‖x.val‖ < r ∧ ∀ W : Set CompleteErdosSpace, IsClopen W → x ∈ W →
      ∃ y ∈ W, dist y x < δ ∧ r < ‖y.val‖ := by
  obtain ⟨U, hU, hxU, hu⟩ := cylinder x hd
  let b := ‖x.val‖ ^ 2 + δ ^ 2 / 16
  have hb : ‖x.val‖ < Real.sqrt b :=
    (Real.lt_sqrt (norm_nonneg _)).mpr (by unfold b; nlinarith)
  obtain ⟨r, hr, hr'⟩ := exists_between hb
  refine ⟨r, hr, fun W hw hx ↦ ?_⟩
  by_contra! h
  let D := (W ∩ U) ∩ {y : CompleteErdosSpace | ‖y.val‖ ≤ r}
  have hD : IsClopen D := by
    have hc : Continuous (fun y : CompleteErdosSpace ↦ ‖y.val‖) := continuous_subtypeVal.norm
    refine ⟨(hw.isClosed.inter hU.isClosed).inter (isClosed_le hc continuous_const), ?_⟩
    have he : D = (W ∩ U) ∩ {y : CompleteErdosSpace | ‖y.val‖ < Real.sqrt b} := by
      refine Subset.antisymm (fun y hy ↦ ⟨hy.1, lt_of_le_of_lt hy.2 hr'⟩) ?_
      rintro y ⟨hy, hy'⟩
      have hsq := (Real.lt_sqrt (norm_nonneg y.val)).mp hy'
      exact ⟨hy, h y hy.1 (hu y hy.2 hsq.le)⟩
    rw [he]
    exact (hw.isOpen.inter hU.isOpen).inter (isOpen_lt hc continuous_const)
  exact not_clopen_bounded hD ⟨x, ⟨hx, hxU⟩, hr.le⟩ r (fun _ hy ↦ hy.2)

end TopologyByExample.CompleteErdosSpace
