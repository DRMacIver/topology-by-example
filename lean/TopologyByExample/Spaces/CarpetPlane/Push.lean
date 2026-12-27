/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPlane.Taper
import Mathlib.Tactic.Linarith

/-!
# Moving points inside an open rectangle

A piecewise linear change along a vertical line can be tapered across an arbitrarily
thin transverse strip. Changes of the two coordinates in sequence can therefore take
any point inside a square to any other.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPlane

open Metric

variable {a b s t u η : ℝ}

/-- Open strip of half-width `η` cut between two horizontal lines. -/
def box (u η a b : ℝ) : Set P := {z | |z.1 - u| < η ∧ a < z.2 ∧ z.2 < b}

private theorem push_up (u : ℝ) (hη : 0 < η) (ha : a < s) (hb : t < b) (h : s ≤ t) :
    ∃ g : P ≃ₜ P, Vertical g ∧ Supported (box u η a b) g ∧ g (u, s) = (u, t) := by
  have ht := ha.trans_le h
  have hs := h.trans_lt hb
  let d := (t - a) / (s - a)
  let e := (b - t) / (b - s)
  have hd : 1 ≤ d := (one_le_div (sub_pos.mpr ha)).mpr (sub_le_sub_right h a)
  have he : e ≤ 1 := (div_le_one (sub_pos.mpr hs)).mpr (sub_le_sub_left h b)
  have hd' : 0 < d := zero_lt_one.trans_le hd
  have he' : 0 < e := div_pos (sub_pos.mpr hb) (sub_pos.mpr hs)
  let f (z : P) := max z.2 (min (z.2 + (t - s) * (1 - |z.1 - u| / η))
    (min (a + d * (z.2 - a)) (b + e * (z.2 - b))))
  have hc : Continuous f := by
    unfold f
    fun_prop
  have hm (x : ℝ) : StrictMono fun y : ℝ ↦ f (x, y) := by
    intro y z hyz
    have hl := add_lt_add_right (mul_lt_mul_of_pos_left (sub_lt_sub_right hyz a) hd') a
    have hu := add_lt_add_right (mul_lt_mul_of_pos_left (sub_lt_sub_right hyz b) he') b
    exact max_lt_max hyz (lt_min ((min_le_left _ _).trans_lt (add_lt_add_left hyz _))
      ((min_le_right _ _).trans_lt
        (lt_min ((min_le_left _ _).trans_lt hl) ((min_le_right _ _).trans_lt hu))))
  have hfix (z : P) (hz : z ∉ box u η a b) : f z = z.2 := by
    unfold f
    apply max_eq_left
    by_cases hx : |z.1 - u| < η
    · apply (min_le_right _ _).trans
      by_cases hy : a < z.2
      · apply (min_le_right _ _).trans
        have h' : b ≤ z.2 := le_of_not_gt fun he ↦ hz ⟨hx, hy, he⟩
        nlinarith [mul_nonneg (sub_nonneg.mpr he) (sub_nonneg.mpr h')]
      · apply (min_le_left _ _).trans
        have h' := le_of_not_gt hy
        nlinarith [mul_nonneg (sub_nonneg.mpr hd) (sub_nonneg.mpr h')]
    · apply (min_le_left _ _).trans
      have h' := (one_le_div hη).mpr (le_of_not_gt hx)
      exact add_le_of_nonpos_right
        (mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr h) (sub_nonpos.mpr h'))
  have hsub : box u η a b ⊆ ball (u, a) (max η (b - a)) := by
    rintro z ⟨hx, hy, hy'⟩
    rw [mem_ball, dist_eq_max, max_lt_iff]
    exact ⟨hx.trans_le (le_max_left _ _), (abs_lt.mpr
      ⟨by linarith, sub_lt_sub_right hy' a⟩).trans_le (le_max_right _ _)⟩
  obtain ⟨g, hg, eg⟩ := vertical_of_continuous f hc hm
    (fun z hz ↦ hfix z (mt (@hsub z) hz))
  refine ⟨g, hg, ?_, ?_⟩
  · intro z hz
    rw [eg, hfix z hz]
  · have hl : a + d * (s - a) = t := by
      rw [show d * (s - a) = t - a from div_mul_cancel₀ _ (sub_ne_zero.mpr ha.ne')]
      abel
    have hu : b + e * (s - b) = t := by
      rw [← neg_sub b s, mul_neg,
        show e * (b - s) = b - t from div_mul_cancel₀ _ (sub_ne_zero.mpr hs.ne')]
      abel
    simp [eg, f, hl, hu, max_eq_right h]

/-- Move one point to another along the same vertical line, with support in an
arbitrarily thin rectangle containing the intervening segment. -/
theorem push (u : ℝ) (hη : 0 < η) (hs : s ∈ Ioo a b) (ht : t ∈ Ioo a b) :
    ∃ g : P ≃ₜ P, Vertical g ∧ Supported (box u η a b) g ∧ g (u, s) = (u, t) := by
  rcases le_total s t with h | h
  · exact push_up u hη hs.1 ht.2 h
  obtain ⟨g, hg, hh, he⟩ := push_up u hη ht.1 hs.2 h
  exact ⟨g.symm, hg.symm, hh.symm, (g.symm_apply_eq.mpr he.symm)⟩

variable {c x y : P} {r : ℝ}

private theorem push_one (hx : x ∈ ball c r) (hy : y ∈ ball c r) :
    ∃ g : P ≃ₜ P, Generated g ∧ Supported (ball c r) g ∧ g x = (x.1, y.2) := by
  have hη := sub_pos.mpr ((fst_bound x c).trans_lt (mem_ball.mp hx))
  have h (z : P) (hz : z ∈ ball c r) : z.2 ∈ Ioo (c.2 - r) (c.2 + r) := by
    have h' := abs_lt.mp ((snd_bound z c).trans_lt (mem_ball.mp hz))
    constructor <;> linarith
  obtain ⟨g, hg, hh, he⟩ := push x.1 hη (h x hx) (h y hy)
  refine ⟨g, .vertical hg, hh.mono ?_, he⟩
  rintro z ⟨hz, hz', hz''⟩
  rw [mem_ball, dist_eq_max, max_lt_iff]
  exact ⟨by linarith [abs_sub_le z.1 x.1 c.1], abs_lt.mpr (by constructor <;> linarith)⟩

/-- An elementary homeomorphism supported inside a square takes any specified interior
point to any other. -/
theorem move (hx : x ∈ ball c r) (hy : y ∈ ball c r) :
    ∃ g : P ≃ₜ P, Generated g ∧ Supported (ball c r) g ∧ g x = y := by
  obtain ⟨g, hg, hgs, eg⟩ := push_one hx hy
  have h (z : P) (hz : z ∈ ball c r) : exchange z ∈ ball (exchange c) r := by
    rw [mem_ball, exchange_isometry.dist_eq]
    exact hz
  obtain ⟨k, hk, hks, ek⟩ := push_one (h _ (hgs.maps hx)) (h _ hy)
  refine ⟨g.trans ((exchange.trans k).trans exchange.symm),
    hg.trans ((generated_exchange.trans hk).trans generated_exchange.symm),
    hgs.trans ((hks.conjugate exchange).mono ?_), ?_⟩
  · intro z hz
    change dist (exchange z) (exchange c) < r at hz
    rw [exchange_isometry.dist_eq] at hz
    exact hz
  · change exchange.symm (k (exchange (g x))) = y
    rw [ek, eg]
    rfl

end TopologyByExample.CarpetPlane
