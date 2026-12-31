/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointGraphShift
public import TopologyByExample.Theorems.FixedPointGraphValues
public import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Moving one coordinate of a graph

When all other coordinates identify a point of a compact set, a
prescribed small shift can be realised by an ambient isotopy in this
coordinate alone. All points outside the open half-unit cube stay fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {X ι : Type*} [TopologicalSpace X] [CompactSpace X] [Fintype ι]
local notation "V" => (ι → ℝ)

/-- Realise a prescribed small change in one coordinate by an isotopy
supported in the half-unit cube. The projection to the other coordinates
must identify each original point. -/
theorem graph_coordinate (i : ι) {u : X → V} {w : X → ℝ} (hu : Continuous u)
    (hw : Continuous w) (hi : ∀ x y, (∀ j, j ≠ i → u x j = u y j) → x = y)
    {A : ℝ} (hA : 0 ≤ A) (hb : ∀ x, |w x| ≤ min A (1 / 4))
    (hm : ∀ x, w x ≠ 0 → |u x i| ≤ 1 / 6 ∧ ‖u x‖ ≤ 1 / 4) :
    ∃ H : Isotopy V, (∀ t y j, j ≠ i → H.map t y j = y j) ∧
      (∀ t y, dist (H.map t y i) (y i) ≤ A) ∧
      (∀ t y, 1 / 2 ≤ ‖y‖ → H.map t y = y) ∧
      ∀ x, H.map 1 (u x) i = u x i + w x := by
  classical
  let e := Homeomorph.funSplitAt ℝ i
  let z (x : X) := (e (u x)).2
  have hz : Continuous z := (e.continuous.comp hu).snd
  have hzi : Function.Injective z := by
    intro x y h
    exact hi x y fun j hj ↦ congrFun h ⟨j, hj⟩
  have hzm (x) (hx : w x ≠ 0) : |u x i| ≤ 1 / 6 ∧ ‖z x‖ ≤ 1 / 4 := by
    obtain ⟨ha, hd⟩ := hm x hx
    refine ⟨ha, (pi_norm_le_iff_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 4)).mpr fun j ↦ ?_⟩
    exact (norm_le_pi_norm (u x) j.val).trans hd
  obtain ⟨s, v, hs, hv, hs', hv', hv₀, he⟩ := graph_shift_values hz hzi
    (continuous_pi_iff.mp hu i) hw hA hb hzm
  obtain ⟨G, hg, hd, ho, hp⟩ := graph_shift_isotopy hs hv hs'
    (fun y ↦ (hv' y).trans (min_le_right _ _))
  let H := G.conjugate e.symm
  have heq (t y) : e (H.map t y) = G.map t (e y) :=
    e.apply_symm_apply _
  refine ⟨H, fun t y j hj ↦ ?_, fun t y ↦ ?_, fun t y hy ↦ ?_, fun x ↦ ?_⟩
  · have h : (e (H.map t y)).2 = (e y).2 := by rw [heq, hg]
    exact congrFun h ⟨j, hj⟩
  · change dist (e (H.map t y)).1 (e y).1 ≤ A
    rw [heq]
    exact (hd _ _).trans ((hv' _).trans (min_le_left _ _))
  · apply e.injective
    rw [heq]
    apply ho
    by_cases h : 1 / 2 ≤ |y i|
    · exact Or.inl h
    refine Or.inr (hv₀ _ (le_of_not_gt fun h' ↦ hy.not_gt ?_))
    rw [pi_norm_lt_iff (by norm_num : (0 : ℝ) < 1 / 2)]
    intro j
    by_cases hj : j = i
    · rw [hj, Real.norm_eq_abs]
      exact lt_of_not_ge h
    exact (norm_le_pi_norm (e y).2 ⟨j, hj⟩).trans_lt h'
  · have h : e (H.map 1 (u x)) = (u x i + w x, z x) := by
      rw [heq]
      exact (hp _ _ (he x).2).trans (by rw [(he x).1])
    exact congrArg Prod.fst h

end TopologyByExample.FixedPointIndex
