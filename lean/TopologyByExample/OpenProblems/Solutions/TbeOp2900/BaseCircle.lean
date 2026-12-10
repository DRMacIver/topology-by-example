/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2900.Model
import Mathlib.Tactic

/-!
# Shrinking the two-point suspension at a diametral latitude

A pair at equal height realizing a positive diameter must use both labels. All other
points then lie on the same latitude, since vertical displacement costs more than the
possible decrease in the distance between labels. Moving this latitude toward the nearer
pole shrinks its diameter.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

/-- The horizontal weight used for the circle. -/
abbrev circleWeight : ℝ := 1 / 256

private theorem dist_unit (x y : Unit → ℝ) : dist x y = |x () - y ()| := by
  obtain ⟨⟨⟩, h⟩ := dist_attained x y
  exact h.symm

private theorem dist_circle (s t : I) (x y : Unit → ℝ) :
    dist (liftPoint circleWeight s x) (liftPoint circleWeight t y) =
      |(s : ℝ) - t| + |circleWeight * radius s * x () - circleWeight * radius t * y ()| := by
  rw [dist_lift, dist_unit]
  rfl

/-- The two-point model satisfies the coordinate bound used for suspensions. -/
theorem bounded_base : BoundedCoords base := by
  rintro x (h | h) ⟨⟩ <;> simp [h]

private theorem homogeneous_latitude {a : Type} (t : a → I) (x : a → base) (D : ℝ)
    (hD : 0 < D) (hd : ∀ i j, dist (liftPoint circleWeight (t i) (x i).val)
      (liftPoint circleWeight (t j) (x j).val) ≤ D) {i j : a} (he : t j = t i)
    (hij : D ≤ dist (liftPoint circleWeight (t i) (x i).val)
      (liftPoint circleWeight (t j) (x j).val)) :
    D = circleWeight * radius (t i) ∧ ∀ k, t k = t i := by
  rw [he, same_height _ (by norm_num [circleWeight]), dist_unit] at hij
  have hex := hd i j
  rw [he, same_height _ (by norm_num [circleWeight]), dist_unit] at hex
  have heq : D = circleWeight * radius (t i) := by
    rcases (x i).property with h | h <;> rcases (x j).property with h' | h' <;>
      norm_num [h, h', circleWeight] at hij hex ⊢ <;> linarith
  refine ⟨heq, fun k => ?_⟩
  by_contra! hne
  have hs : 0 < |(t k : ℝ) - t i| := abs_pos.mpr (sub_ne_zero.mpr (Subtype.coe_ne_coe.mpr hne))
  have ha := hd k i
  have hb := hd k j
  rw [dist_circle] at ha hb
  rw [he] at hb
  have hr := radius_lipschitz (t k) (t i)
  have hc := neg_le_abs (radius (t k) - radius (t i))
  have hl := radius_nonneg (t k)
  have hm := radius_nonneg (t i)
  rcases (x i).property with hi | hi <;> rcases (x j).property with hj | hj <;>
    rcases (x k).property with hk | hk <;>
    norm_num [hi, hj, hk, circleWeight, abs_of_nonneg hl, abs_of_nonneg hm, abs_mul]
      at ha hb hij heq <;>
    linarith

private theorem lower_radius (s : I) {u : ℝ} (hu : 0 ≤ u) (hus : u ≤ radius s) :
    ∃ s' : I, |(s' : ℝ) - s| = u ∧ radius s' = radius s - u := by
  unfold radius at *
  rcases le_total (s : ℝ) (1 - s) with hs | hs
  · rw [min_eq_left hs] at hus ⊢
    let s' : I := ⟨(s : ℝ) - u, by constructor <;> linarith [s.property.2]⟩
    refine ⟨s', ?_, ?_⟩
    · change |(s : ℝ) - u - s| = u
      rw [show (s : ℝ) - u - s = -u by ring, abs_neg, abs_of_nonneg hu]
    · exact min_eq_left (by change (s : ℝ) - u ≤ 1 - (s - u); linarith)
  · rw [min_eq_right hs] at hus ⊢
    let s' : I := ⟨(s : ℝ) + u, by constructor <;> linarith [s.property.1]⟩
    refine ⟨s', ?_, ?_⟩
    · change |(s : ℝ) + u - s| = u
      rw [show (s : ℝ) + u - s = u by ring, abs_of_nonneg hu]
    · change min ((s : ℝ) + u) (1 - (s + u)) = 1 - s - u
      rw [min_eq_right (by linarith)]
      ring

/-- If a diametral pair is contained in one latitude, move the entire configuration toward
the nearer pole. -/
theorem shrink_circle_latitude {a : Type} (t : a → I) (x : a → base) (D : ℝ)
    (hD : 0 < D) (hd : ∀ i j, dist (liftPoint circleWeight (t i) (x i).val)
      (liftPoint circleWeight (t j) (x j).val) ≤ D)
    {i j : a} (he : t i = t j)
    (hij : D ≤ dist (liftPoint circleWeight (t i) (x i).val)
      (liftPoint circleWeight (t j) (x j).val)) :
    ∀ᶠ h in 𝓝[>] (0 : ℝ), ∃ q : a → susp circleWeight base,
      (∀ k, dist (q k).val (liftPoint circleWeight (t k) (x k).val) ≤ 257 * h) ∧
      ∀ k m, dist (q k) (q m) ≤ D - h := by
  obtain ⟨hdiam, hall⟩ := homogeneous_latitude t x D hD hd he.symm hij
  filter_upwards [self_mem_nhdsWithin, eventually_nhdsWithin_of_eventually_nhds
    (gt_mem_nhds hD)] with h hh hsmall
  have hp : 0 < h := hh
  have hsmall' : h < D := hsmall
  obtain ⟨s', hmove, hr⟩ := lower_radius (t i) (u := 256 * h) (by positivity)
    (by dsimp [circleWeight] at hdiam; linarith)
  let q (k : a) : susp circleWeight base :=
    ⟨liftPoint circleWeight s' (x k).val, ⟨s', (x k).val, (x k).property, rfl⟩⟩
  refine ⟨q, fun k => ?_, fun k m => ?_⟩
  · change dist (liftPoint circleWeight s' (x k).val)
      (liftPoint circleWeight (t k) (x k).val) ≤ 257 * h
    rw [dist_circle, hall k, hmove, hr]
    rcases (x k).property with hk | hk
    · simp [hk]
      linarith
    · simp only [hk, mul_one]
      rw [show circleWeight * (radius (t i) - 256 * h) - circleWeight * radius (t i) = -h by
        dsimp [circleWeight]; ring, abs_neg, abs_of_pos hp]
      linarith
  · change dist (liftPoint circleWeight s' (x k).val) (liftPoint circleWeight s' (x m).val) ≤ D - h
    rw [same_height _ (by norm_num [circleWeight]), dist_unit, hr]
    rcases (x k).property with hk | hk <;> rcases (x m).property with hm | hm <;>
      norm_num [hk, hm, circleWeight] at hdiam ⊢ <;> linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp2900
