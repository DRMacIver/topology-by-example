/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import Mathlib.Topology.Instances.AddCircle.Real
import Mathlib.Tactic

/-!
# A separately continuous collapse of the torus onto its coordinate circles

In one coordinate, a loop of degree one travels along a short interval whose
position depends on the other coordinate. The interval collapses from one side
of its limiting point, so every individual section is continuous.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2456

/-- The circle with period one. -/
abbrev C₁ := AddCircle (1 : ℝ)

/-- The two coordinate circles with their common origin. -/
abbrev W := {p : C₁ × C₁ // p.1 = 0 ∨ p.2 = 0}

private def radius (t : ℝ) := min t (1 - t)

private theorem radius_le (t : ℝ) : radius t ≤ 1 / 2 := by
  have := min_le_left t (1 - t)
  have := min_le_right t (1 - t)
  dsimp [radius]
  linarith

private theorem continuous_radius : Continuous radius := by unfold radius; fun_prop

private def leftEnd (a : ℝ) := 1 - a - (1 - 2 * a) ^ 2

private def clipped (s a : ℝ) := max 0 (min 1 ((s - leftEnd a) / (1 - 2 * a) ^ 2))

private def arc (s a : ℝ) : C₁ := if a = 1 / 2 then 0 else ↑(clipped s a)

private theorem arc_left {s a : ℝ} (h : s ≤ leftEnd a) : arc s a = 0 := by
  have hr : (s - leftEnd a) / (1 - 2 * a) ^ 2 ≤ 0 :=
    div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr h) (sq_nonneg _)
  simp [arc, clipped, max_eq_left ((min_le_right _ _).trans hr)]

private theorem arc_right {s a : ℝ} (h : 1 - a ≤ s) : arc s a = 0 := by
  by_cases ha : a = 1 / 2
  · simp [arc, ha]
  have hp := sq_pos_of_ne_zero (show 1 - 2 * a ≠ 0 by intro H; apply ha; linarith)
  have hr : 1 ≤ (s - leftEnd a) / (1 - 2 * a) ^ 2 := by
    apply (le_div_iff₀ hp).2
    dsimp [leftEnd]
    linarith
  rw [arc, ite_eq_right ha, clipped, min_eq_left hr, max_eq_right zero_le_one]
  exact AddCircle.coe_period 1

private theorem continuous_arc_left (a : ℝ) : Continuous (arc · a) := by
  by_cases h : a = 1 / 2
  · simpa [arc, h] using (continuous_const : Continuous fun _ : ℝ ↦ (0 : C₁))
  simp only [arc, ite_eq_right h, clipped]
  apply (AddCircle.continuous_mk' 1).comp
  fun_prop

private theorem arc_center (s : ℝ) :
    ∀ᶠ a in 𝓝[Set.Iic (1 / 2 : ℝ)] (1 / 2), arc s a = 0 := by
  rcases le_or_gt s (1 / 2) with hs | hs
  · have h₁ : ∀ᶠ a in 𝓝[Set.Iic (1 / 2 : ℝ)] (1 / 2), 1 / 4 < a :=
      eventually_nhdsWithin_of_eventually_nhds (lt_mem_nhds (by norm_num))
    filter_upwards [h₁, self_mem_nhdsWithin] with a ha hb
    apply arc_left
    have hm := mul_nonneg (sub_nonneg.mpr (show (1 / 4 : ℝ) ≤ a from ha.le))
      (sub_nonneg.mpr (show a ≤ (1 / 2 : ℝ) from hb))
    dsimp [leftEnd]
    nlinarith
  · have h₁ : 1 - s < 1 / 2 := by linarith
    filter_upwards [eventually_nhdsWithin_of_eventually_nhds (lt_mem_nhds h₁)] with a ha
    exact arc_right (by linarith)

private theorem continuous_arc_radius (s : ℝ) : Continuous (fun t ↦ arc s (radius t)) := by
  apply continuous_iff_continuousAt.mpr
  intro t
  by_cases h : radius t = 1 / 2
  · have ht : Tendsto radius (𝓝 t) (𝓝[Set.Iic (1 / 2 : ℝ)] (1 / 2)) := by
      rw [tendsto_nhdsWithin_iff]
      exact ⟨h ▸ continuous_radius.continuousAt, Eventually.of_forall radius_le⟩
    apply ContinuousAt.congr_of_eventuallyEq (f := fun _ : ℝ ↦ (0 : C₁)) continuousAt_const
    exact ht.eventually (arc_center s)
  · have ht := continuous_radius.continuousAt (x := t)
    have hn : 1 - 2 * radius t ≠ 0 := by intro he; apply h; linarith
    have he : (fun u ↦ arc s (radius u)) =ᶠ[𝓝 t]
        (fun u ↦ ((clipped s (radius u) : ℝ) : C₁)) := by
      filter_upwards [ht.eventually_ne h] with u hu
      simp only [arc, ite_eq_right hu]
    apply ContinuousAt.congr_of_eventuallyEq _ he
    apply (AddCircle.continuous_mk' 1).continuousAt.comp
    unfold clipped leftEnd
    fun_prop (disch := positivity)

private theorem arc_base (s : ℝ) (hs : s ∈ Icc 0 1) : arc s 0 = ↑s := by
  simp [arc, clipped, leftEnd, min_eq_right hs.2, max_eq_right hs.1]

private theorem arc_outside {s t : ℝ} (ht : t ∈ Icc 0 1)
    (h : radius s ≤ radius t) : arc s (radius t) = 0 := by
  let a := radius t
  have ha : 0 ≤ a := le_min ht.1 (sub_nonneg.mpr ht.2)
  have hb : a ≤ 1 / 2 := radius_le _
  have hleft : a ≤ leftEnd a := by
    dsimp [leftEnd]
    nlinarith [mul_nonneg ha (sub_nonneg.mpr hb)]
  rcases le_or_gt s (1 - s) with hs | hs
  · change min s (1 - s) ≤ a at h
    rw [min_eq_left hs] at h
    exact arc_left (h.trans hleft)
  · apply arc_right
    have : 1 - s ≤ a := by change min s (1 - s) ≤ a at h; rwa [min_eq_right hs.le] at h
    linarith

private def rep (x : C₁) : ℝ := AddCircle.equivIco (1 : ℝ) 0 x

private theorem rep_mem (x : C₁) : rep x ∈ Icc 0 1 := by
  exact Ico_subset_Icc_self (by simpa [rep] using
    (AddCircle.equivIco (1 : ℝ) 0 x).property)

private theorem rep_zero : rep 0 = 0 := by
  exact AddCircle.equivIco_coe_of_mem (by norm_num)

private theorem rep_coe (x : C₁) : (rep x : C₁) = x := AddCircle.coe_equivIco

private def coord (x y : C₁) := arc (rep x) (radius (rep y))

private theorem cont_coord_first (y : C₁) : Continuous (coord · y) := by
  let a := radius (rep y)
  apply AddCircle.liftIco_zero_continuous (p := (1 : ℝ)) (f := fun s ↦ arc s a)
  · have h₀ : radius 0 = 0 := by norm_num [radius]
    have h₁ : radius 1 = 0 := by norm_num [radius]
    have h : 0 ≤ a := le_min (rep_mem y).1 (sub_nonneg.mpr (rep_mem y).2)
    exact (arc_outside (s := 0) (rep_mem y) (h₀.symm ▸ h)).trans
      (arc_outside (s := 1) (rep_mem y) (h₁.symm ▸ h)).symm
  · exact (continuous_arc_left a).continuousOn

private theorem cont_coord_second (x : C₁) : Continuous (coord x) := by
  apply AddCircle.liftIco_zero_continuous (p := (1 : ℝ))
    (f := fun t ↦ arc (rep x) (radius t))
  · norm_num [radius]
  · exact (continuous_arc_radius _).continuousOn

/-- A retraction of the torus onto the figure eight which is continuous on horizontal and
vertical circles separately. -/
private def pinch (x y : C₁) : W := by
  exact ⟨(coord x y, coord y x), (le_total (radius (rep x)) (radius (rep y))).elim
    (fun h ↦ Or.inl (arc_outside (rep_mem y) h))
    (fun h ↦ Or.inr (arc_outside (rep_mem x) h))⟩

/-- Continuity of a horizontal section of the retraction. -/
private theorem continuous_pinch_first (y : C₁) : Continuous (pinch · y) :=
  ((cont_coord_first y).prodMk (cont_coord_second y)).subtype_mk _

/-- Continuity of a vertical section of the retraction. -/
private theorem continuous_pinch_second (x : C₁) : Continuous (pinch x) :=
  ((cont_coord_second x).prodMk (cont_coord_first x)).subtype_mk _

/-- The retraction fixes the two circle axes. -/
private theorem pinch_fix (p : W) : pinch p.val.1 p.val.2 = p := by
  have h (x : C₁) : coord x 0 = x := by
    simp only [coord, rep_zero, show radius 0 = 0 by norm_num [radius], arc_base _ (rep_mem x),
      rep_coe]
  have k (x : C₁) : coord 0 x = 0 := by
    apply arc_outside (rep_mem x)
    rw [rep_zero, show radius 0 = 0 by norm_num [radius]]
    exact le_min (rep_mem x).1 (sub_nonneg.mpr (rep_mem x).2)
  rcases p with ⟨⟨x,y⟩, hx | hy⟩ <;> apply Subtype.ext
  · change x = 0 at hx
    subst x
    exact Prod.ext (k _) (h _)
  · change y = 0 at hy
    subst y
    exact Prod.ext (h _) (k _)

/-- The figure eight is a retract of the torus by a map with continuous coordinate sections. -/
theorem exists_pinch : ∃ r : C₁ → C₁ → W,
    (∀ y, Continuous (r · y)) ∧ (∀ x, Continuous (r x)) ∧ ∀ p : W, r p.val.1 p.val.2 = p :=
  ⟨pinch, continuous_pinch_first, continuous_pinch_second, pinch_fix⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2456
