/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Real.Pi.Bounds
public import TopologyByExample.OpenProblems.Solutions.TbeOp4000.PuncturedPlane

/-!
# A double wheel avoiding a countable subset of the plane

Three marked points on a circle can be joined through its interior to its center, and through
its exterior to any prescribed exterior point. The circle arcs avoid the opposite marked point.
The construction avoids every deleted point.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public noncomputable section

open Set Metric Function Topology Complex Real

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

private theorem arc_avoiding {c : ℂ} {r a b k : ℝ} (hr : 0 < r)
    (ha : a ∈ Ioo 0 π) (hb : b ∈ Ioo 0 π) (hk : k ∈ Ioo 0 π) (h₁ : a ≠ k) (h₂ : b ≠ k) :
    JoinedIn (sphere c r \ {circleMap c r k}) (circleMap c r a) (circleMap c r b) := by
  let F := circleMap c r
  let U := Ioo k (k + 2 * π)
  have hp : IsPathConnected U := (convex_Ioo ..).isPathConnected
    (nonempty_Ioo.mpr (by linarith [pi_pos]))
  have lift {v : ℝ} (hv : v ∈ Ioo 0 π) (hne : v ≠ k) : F v ∈ F '' U := by
    rcases hne.lt_or_gt with h | h
    · exact ⟨v + 2 * π, ⟨by linarith [hk.2, hv.1, pi_pos], by linarith⟩,
        periodic_circleMap c r v⟩
    · exact ⟨v, ⟨h, by linarith [hv.2, hk.1, pi_pos]⟩, rfl⟩
  apply ((hp.image (continuous_circleMap c r)).joinedIn _ (lift ha h₁) _ (lift hb h₂)).mono
  rintro _ ⟨v, hv, rfl⟩
  refine ⟨circleMap_mem_sphere c hr.le v, fun he => ?_⟩
  have he' : F v = F k := he
  have := eq_of_circleMap_eq hr.ne' (show |v - k| < 2 * π by
    rw [abs_of_pos (sub_pos.mpr hv.1)]
    linarith [hv.2]) he'
  exact hv.1.ne' this

private theorem radial_join {S : Set ℂ} {c : ℂ} {θ a b : ℝ}
    (hab : a ≤ b) (h : ∀ s ∈ Icc a b, circleMap c s θ ∈ S) :
    JoinedIn S (circleMap c a θ) (circleMap c b θ) := by
  have hp := (convex_Icc a b).isPathConnected (nonempty_Icc.mpr hab)
  have hf : Continuous (fun s : ℝ => circleMap c s θ) := by unfold circleMap; fun_prop
  apply ((hp.image hf).joinedIn _ (mem_image_of_mem _ (left_mem_Icc.mpr hab)) _
    (mem_image_of_mem _ (right_mem_Icc.mpr hab))).mono
  rintro _ ⟨s, hs, rfl⟩
  exact h s hs

/-- The planar drawing of a double wheel, with one pole at the center and a second outside. -/
theorem wheel_paths {S : Set ℂ} (hS : Sᶜ.Countable) {c y : ℂ} (hc : c ∈ S) (hy : y ∈ S)
    {r : ℝ} (hr : 0 < r) (hd : r < dist y c) :
    ∃ m : Fin 3 → ℂ, Injective m ∧ (∀ i, m i ∈ sphere c r) ∧
      (∀ i, JoinedIn ((ball c r ∪ {m i}) ∩ S) c (m i)) ∧
      (∀ i, JoinedIn (({z : ℂ | r < dist z c} ∪ {m i}) ∩ S) y (m i)) ∧
      ∀ i j k, i ≠ k → j ≠ k → JoinedIn (sphere c r \ {m k}) (m i) (m j) := by
  have ex (i : Fin 3) := exists_safe_angle hS c
    (show (i.val : ℝ) < (i.val : ℝ) + 1 by linarith)
  choose θ bounds safe using ex
  let m (i : Fin 3) := circleMap c r (θ i)
  have hθ (i : Fin 3) : θ i ∈ Ioo 0 π := by
    have hi : (i.val : ℝ) ≤ 2 := by exact_mod_cast (show i.val ≤ 2 by omega)
    exact ⟨(Nat.cast_nonneg i.val).trans_lt (bounds i).1, by linarith [(bounds i).2, pi_gt_three]⟩
  have injθ : Injective θ := by
    intro i j he
    apply Fin.ext
    by_contra h
    rcases lt_or_gt_of_ne h with h | h
    · have hi : (i.val : ℝ) + 1 ≤ j.val := by exact_mod_cast h
      linarith [(bounds i).2, (bounds j).1]
    · have hi : (j.val : ℝ) + 1 ≤ i.val := by exact_mod_cast h
      linarith [(bounds j).2, (bounds i).1]
  refine ⟨m, fun i j he => injθ (eq_of_circleMap_eq hr.ne' ?_ he),
    fun i => circleMap_mem_sphere c hr.le _, ?_, ?_, ?_⟩
  · rw [abs_lt]
    constructor <;> linarith [(hθ i).1, (hθ j).1, (hθ i).2, (hθ j).2, pi_pos]
  · intro i
    nth_rw 2 [← show circleMap c 0 (θ i) = c by simp]
    apply radial_join hr.le
    intro s hs
    have hm : dist (circleMap c s (θ i)) c = s := circleMap_mem_sphere c hs.1 _
    refine ⟨?_, ?_⟩
    · rcases hs.2.eq_or_lt with rfl | h
      · exact Or.inr rfl
      · exact Or.inl (hm.trans_lt h)
    · rcases hs.1.eq_or_lt with rfl | h
      · simpa using hc
      · exact safe i s h
  · intro i
    let e := {z : ℂ | r < dist z c}
    have hh : circleMap c (2 * r) (θ i) ∈ e := by
      change r < dist _ c
      rw [show dist (circleMap c (2 * r) (θ i)) c = 2 * r from
        circleMap_mem_sphere c (by positivity) _]
      linarith
    have p := (countable_exterior_paths hS c hr).joinedIn y ⟨hd, hy⟩ _
      ⟨hh, safe i _ (by positivity)⟩
    apply (p.mono (inter_subset_inter_left _ subset_union_left)).trans
    apply JoinedIn.symm
    apply radial_join (show r ≤ 2 * r by linarith)
    intro s hs
    refine ⟨?_, safe i s (hr.trans_le hs.1)⟩
    rcases hs.1.eq_or_lt with rfl | h
    · exact Or.inr rfl
    · exact Or.inl (h.trans_eq <| (show dist (circleMap c s (θ i)) c = s from
        circleMap_mem_sphere c (hr.trans h).le _).symm)
  · intro i j k hi hj
    exact arc_avoiding hr (hθ i) (hθ j) (hθ k) (injθ.ne hi) (injθ.ne hj)

end TopologyByExample.OpenProblems.Solutions.TbeOp4000
