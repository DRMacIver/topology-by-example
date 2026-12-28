/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPlane.Frames
import Mathlib.Tactic.Linarith

/-!
# Flattening square boundaries by elementary changes

Near a square boundary point the signed distance to the boundary can be used as
the second coordinate of an elementary chart. At a corner, two shears replace
the second coordinate by the minimum of the two inward coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMotions

open Metric CarpetPlane OpenApproximation

private def orient (x c : ℝ) : ℝ ≃ₜ ℝ :=
  if c < x then
    { toFun := fun z ↦ x - z
      invFun := fun z ↦ x - z
      left_inv := fun _ ↦ sub_sub_cancel _ _
      right_inv := fun _ ↦ sub_sub_cancel _ _ }
  else
    { toFun := fun z ↦ z - x
      invFun := fun z ↦ z + x
      left_inv := fun _ ↦ sub_add_cancel _ _
      right_inv := fun _ ↦ add_sub_cancel_right _ _ }

private theorem orient_zero (x c : ℝ) : orient x c x = 0 := by
  unfold orient
  split <;> exact sub_self _

private theorem orient_iso (x c : ℝ) : Isometry (orient x c) := by
  apply Isometry.of_dist_eq
  intro z t
  rw [Real.dist_eq, Real.dist_eq]
  unfold orient
  split
  · change |x - z - (x - t)| = _
    rw [sub_sub_sub_cancel_left, abs_sub_comm]
  · change |z - x - (t - x)| = _
    rw [sub_sub_sub_cancel_right]

private theorem orient_near {x c : ℝ} (h : 0 < |x - c|) :
    ∀ᶠ z in 𝓝 x, orient x c z = |x - c| - |z - c| := by
  rcases (sub_ne_zero.mp (abs_pos.mp h)).lt_or_gt with hx | hx
  · filter_upwards [gt_mem_nhds hx] with z hz
    rw [orient, ite_eq_right hx.not_gt, abs_of_neg (sub_neg.mpr hx), abs_of_neg (sub_neg.mpr hz)]
    change z - x = _
    linarith
  · filter_upwards [lt_mem_nhds hx] with z hz
    rw [orient, ite_eq_left hx, abs_of_pos (sub_pos.mpr hx), abs_of_pos (sub_pos.mpr hz)]
    change x - z = _
    linarith

private theorem corner :
    ∃ g : P ≃ₜ P, Generated g ∧ g 0 = 0 ∧ ∀ z, (g z).2 = min z.1 z.2 := by
  let h₁ := shear (continuous_id.neg : Continuous fun x : ℝ ↦ -x)
  let h₂ := shear (continuous_id.min continuous_const :
    Continuous fun x : ℝ ↦ min x 0)
  have hh₁ : Generated h₁ := .vertical (shear_vertical _)
  have hh₂ : Generated h₂ := .vertical (shear_vertical _)
  refine ⟨((exchange.trans h₁).trans exchange).trans h₂,
    ((generated_exchange.trans hh₁).trans generated_exchange).trans hh₂, ?_, ?_⟩
  · apply Prod.ext
    · change (0 : ℝ) + -0 = 0
      simp
    · change (0 : ℝ) + min (0 + -0) 0 = 0
      simp
  · intro z
    change z.2 + min (z.1 + -z.2) 0 = _
    rw [← min_add_add_left, add_zero]
    congr 1
    abel

variable {c x : P} {r : ℝ}

/-- Near any point of a square boundary the signed distance is an elementary
chart coordinate, positive towards the inside. -/
theorem flatten (hr : 0 < r) (hx : dist x c = r) :
    ∃ g : P ≃ₜ P, Generated g ∧ g x = 0 ∧ ∀ᶠ z in 𝓝 x, (g z).2 = r - dist z c := by
  let g := (orient x.1 c.1).prodCongr (orient x.2 c.2)
  have hg : Generated g := .rigid (Isometry.of_dist_eq fun z t ↦ congrArg₂ max
    ((orient_iso _ _).dist_eq z.1 t.1) ((orient_iso _ _).dist_eq z.2 t.2))
  have he : g x = 0 := Prod.ext (orient_zero _ _) (orient_zero _ _)
  have h₁ (h : |x.1 - c.1| = r) : ∀ᶠ z in 𝓝 x, (g z).1 = r - |z.1 - c.1| := by
    rw [← h]
    exact (continuous_fst.tendsto x).eventually (orient_near (h.symm ▸ hr))
  have h₂ (h : |x.2 - c.2| = r) : ∀ᶠ z in 𝓝 x, (g z).2 = r - |z.2 - c.2| := by
    rw [← h]
    exact (continuous_snd.tendsto x).eventually (orient_near (h.symm ▸ hr))
  have hc₁ := (continuous_fst.sub (continuous_const (y := c.1)) :
    Continuous fun z : P ↦ z.1 - c.1).abs
  have hc₂ := (continuous_snd.sub (continuous_const (y := c.2)) :
    Continuous fun z : P ↦ z.2 - c.2).abs
  rw [dist_eq_max] at hx
  rcases lt_trichotomy |x.1 - c.1| |x.2 - c.2| with h | h | h
  · rw [max_eq_right h.le] at hx
    refine ⟨g, hg, he, ?_⟩
    filter_upwards [h₂ hx, (isOpen_lt hc₁ hc₂).mem_nhds h] with z hz hz'
    change |z.1 - c.1| < |z.2 - c.2| at hz'
    rw [hz, dist_eq_max, max_eq_right hz'.le]
  · rw [h, max_self] at hx
    obtain ⟨k, hk, he', hv⟩ := corner
    refine ⟨g.trans k, hg.trans hk, (congrArg k he).trans he', ?_⟩
    filter_upwards [h₁ (h.trans hx), h₂ hx] with z hz hz'
    rw [Homeomorph.trans_apply, hv, hz, hz', dist_eq_max]
    rcases le_total |z.1 - c.1| |z.2 - c.2| with hz | hz
    · rw [max_eq_right hz, min_eq_right (sub_le_sub_left hz r)]
    · rw [max_eq_left hz, min_eq_left (sub_le_sub_left hz r)]
  · rw [max_eq_left h.le] at hx
    refine ⟨g.trans exchange, hg.trans generated_exchange,
      (congrArg exchange he).trans rfl, ?_⟩
    filter_upwards [h₁ hx, (isOpen_lt hc₂ hc₁).mem_nhds h] with z hz hz'
    change (g z).1 = _
    change |z.2 - c.2| < |z.1 - c.1| at hz'
    rw [hz, dist_eq_max, max_eq_left hz'.le]

end TopologyByExample.CarpetMotions
