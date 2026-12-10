/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2900.Motion
public import TopologyByExample.OpenProblems.Solutions.TbeOp2900.Hyperspace

/-!
# The open diameter criterion on a suspension

Moving both latitudes of a pair toward their respective poles increases their height
separation faster than it can decrease the horizontal distance.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

variable {J : Type} [Fintype J] [Nonempty J] {S : Set (J → ℝ)} {l C : ℝ}

omit [Fintype J] [Nonempty J] in
private theorem coordinate_bounds (hl : 0 ≤ l) (hl' : l ≤ 1) (hS : BoundedCoords S)
    (p : susp l S) (j : Bool × J) : p.val j ∈ Icc (0 : ℝ) 1 := by
  obtain ⟨s, x, hx, h⟩ := p.property
  rw [h]
  have hr := radius_nonneg s
  have h₁ : radius s ≤ (s : ℝ) := min_le_left _ _
  have h₂ : radius s ≤ 1 - (s : ℝ) := min_le_right _ _
  have hb : |l * radius s * x j.2| ≤ radius s := calc
    _ = l * radius s * |x j.2| := by rw [abs_mul, abs_of_nonneg (mul_nonneg hl hr)]
    _ ≤ l * radius s := mul_le_of_le_one_right (mul_nonneg hl hr) (hS x hx j.2)
    _ ≤ 1 * radius s := mul_le_mul_of_nonneg_right hl' hr
    _ = _ := one_mul _
  rw [abs_le] at hb
  cases j with
  | mk b i => cases b <;> simp [liftPoint] at * <;> constructor <;> linarith

omit [Nonempty J] in
private theorem diam_susp_le (hl : 0 ≤ l) (hl' : l ≤ 1) (hS : BoundedCoords S) :
    diam (univ : Set (susp l S)) ≤ 1 := by
  apply diam_le_of_forall_dist_le zero_le_one
  intro p _ q _
  change dist p.val q.val ≤ 1
  apply (dist_pi_le_iff zero_le_one).mpr
  intro j
  rw [Real.dist_eq, abs_le]
  have hp := coordinate_bounds hl hl' hS p j
  have hq := coordinate_bounds hl hl' hS q j
  exact ⟨by linarith [hp.1, hq.2], by linarith [hq.1, hp.2]⟩

private def point (l : ℝ) (s : I) (x : S) : susp l S :=
  ⟨liftPoint l s x.val, s, x.val, x.property, rfl⟩

private theorem extend_ordered (hl : 0 ≤ l) (hl' : l < 1) (hS : BoundedCoords S)
    (s t : I) (x y : S) (hst : s ≤ t) (ε : ℝ) (hε : 0 < ε)
    (hd : dist (point l s x) (point l t y) < 1) :
    ∃ a b : susp l S, dist a (point l s x) < ε ∧ dist b (point l t y) < ε ∧
      dist (point l s x) (point l t y) < dist a b := by
  let δ := min (1 / 2 : ℝ) (ε / 4)
  have hδ : 0 < δ := lt_min (by norm_num) (by positivity)
  have hδ₁ : δ ≤ 1 / 2 := min_le_left _ _
  have hδε : δ ≤ ε / 4 := min_le_right _ _
  let u : I := ⟨(1 - δ) * s, by
    exact ⟨mul_nonneg (by linarith) s.property.1,
      (mul_le_of_le_one_left s.property.1 (by linarith)).trans s.property.2⟩⟩
  let v : I := ⟨t + δ * (1 - t), by
    refine ⟨add_nonneg t.property.1 (mul_nonneg hδ.le (sub_nonneg.mpr t.property.2)), ?_⟩
    nlinarith [mul_nonneg (show 0 ≤ 1 - δ by linarith) (sub_nonneg.mpr t.property.2)]⟩
  have hus : (u : ℝ) ≤ s := by
    exact mul_le_of_le_one_left s.property.1 (by linarith)
  have htv : (t : ℝ) ≤ v := le_add_of_nonneg_right (mul_nonneg hδ.le (sub_nonneg.mpr t.property.2))
  have hst' : (s : ℝ) ≤ t := hst
  have hΔs : (s : ℝ) - u ≤ δ := by
    dsimp [u]
    nlinarith [mul_nonneg hδ.le (sub_nonneg.mpr s.property.2)]
  have hΔt : (v : ℝ) - t ≤ δ := by
    dsimp [v]
    nlinarith [mul_nonneg hδ.le t.property.1]
  change dist (liftPoint l s x.val) (liftPoint l t y.val) < 1 at hd
  rw [dist_lift, abs_of_nonpos (sub_nonpos.mpr hst')] at hd
  have hg : 0 < (s : ℝ) - u + ((v : ℝ) - t) := by
    have hgap : 0 < (s : ℝ) + (1 - t) := by
      linarith [show 0 ≤ dist (horizontal l s x.val) (horizontal l t y.val) from dist_nonneg]
    dsimp [u, v]
    nlinarith [mul_pos hδ hgap]
  have hs := horizontal_height hl hS s u x
  have ht := horizontal_height hl hS t v y
  rw [abs_of_nonneg (sub_nonneg.mpr hus)] at hs
  rw [abs_of_nonpos (sub_nonpos.mpr htv)] at ht
  refine ⟨point l u x, point l v y, ?_, ?_, ?_⟩
  · change dist (liftPoint l u x.val) (liftPoint l s x.val) < ε
    rw [dist_comm, dist_lift, abs_of_nonneg (sub_nonneg.mpr hus)]
    nlinarith [mul_nonneg (sub_nonneg.mpr hl'.le) (sub_nonneg.mpr hus)]
  · change dist (liftPoint l v y.val) (liftPoint l t y.val) < ε
    rw [dist_comm, dist_lift, abs_of_nonpos (sub_nonpos.mpr htv)]
    nlinarith [mul_nonneg (sub_nonneg.mpr hl'.le) (sub_nonneg.mpr htv)]
  · change dist (liftPoint l s x.val) (liftPoint l t y.val) <
      dist (liftPoint l u x.val) (liftPoint l v y.val)
    rw [dist_lift, dist_lift, abs_of_nonpos (sub_nonpos.mpr hst'),
      abs_of_nonpos (sub_nonpos.mpr (hus.trans (hst'.trans htv)))]
    nlinarith [dist_triangle4_right (horizontal l s x.val) (horizontal l t y.val)
      (horizontal l u x.val) (horizontal l v y.val), mul_pos (sub_pos.mpr hl') hg]

private theorem enlarge_pair (hl : 0 ≤ l) (hl' : l < 1) (hS : BoundedCoords S)
    (p q : susp l S) (ε : ℝ) (hε : 0 < ε)
    (hd : dist p q < diam (univ : Set (susp l S))) :
    ∃ a b : susp l S, dist a p < ε ∧ dist b q < ε ∧ dist p q < dist a b := by
  obtain ⟨s, x, hx, hpx⟩ := p.property
  obtain ⟨t, y, hy, hqy⟩ := q.property
  let x' : S := ⟨x, hx⟩
  let y' : S := ⟨y, hy⟩
  have hp : p = point l s x' := Subtype.ext hpx
  have hq : q = point l t y' := Subtype.ext hqy
  rw [hp, hq] at hd ⊢
  have h := hd.trans_le (diam_susp_le hl hl'.le hS)
  rcases le_total s t with hst | hts
  · exact extend_ordered hl hl' hS s t x' y' hst ε hε h
  · rw [dist_comm] at h
    obtain ⟨b, a, hb, ha, he⟩ := extend_ordered hl hl' hS t s y' x' hts ε hε h
    exact ⟨a, b, ha, hb, by simpa only [dist_comm] using he⟩

private theorem shrink_tuple {ι : Type} [Fintype ι] {T : Set (ι → ℝ)} (shr : Shrinks T C)
    (m : ℕ) (p : Fin (m + 1) → T) (ε : ℝ) (hε : 0 < ε) (hD : 0 < diam (range p)) :
    ∃ q : Fin (m + 1) → T, (∀ i, dist (q i) (p i) < ε) ∧ diam (range q) < diam (range p) := by
  have H := shr _ p _ hD (fun i j ↦ dist_le_diam_of_mem (finite_range p).isBounded
    (mem_range_self i) (mem_range_self j))
  have hnear : ∀ᶠ h in 𝓝[>] (0 : ℝ), C * h < ε := by
    apply eventually_nhdsWithin_of_eventually_nhds
    exact (isOpen_lt (continuous_const.mul continuous_id) continuous_const).mem_nhds
      (show C * (0 : ℝ) < ε by simpa using hε)
  have hpos : ∀ᶠ h in 𝓝[>] (0 : ℝ), 0 < h := self_mem_nhdsWithin
  obtain ⟨h, hh, hε', q, hq, hd⟩ := (hpos.and (hnear.and H)).exists
  refine ⟨q, fun i ↦ (hq i).trans_lt hε', ?_⟩
  refine (diam_le_of_forall_dist_le_of_nonempty (range_nonempty q) ?_).trans_lt
    (sub_lt_self _ (show 0 < h from hh))
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
  exact hd i j

/-- The diameter map on the locally connected compact suspension model is open whenever
its finite configurations satisfy the uniform shrinking estimate. -/
theorem open_diameter_susp [CompactSpace (susp l S)] [LocallyConnectedSpace (susp l S)]
    [ConnectedSpace (susp l S)] (hl : 0 < l) (hl' : l < 1) (hS : BoundedCoords S)
    (shr : Shrinks (susp l S) C) :
    IsOpenMap (rangeFactorization (fun F : VietorisHyperspace (susp l S) ↦ diam F.val)) :=
  isOpenMap_diam_of_perturbations _ (shrink_tuple shr) fun p q ε hε _ hd ↦
    enlarge_pair hl.le hl' hS p q ε hε hd

end TopologyByExample.OpenProblems.Solutions.TbeOp2900
