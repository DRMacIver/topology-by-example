/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
# Simple sign changes on a compact subset of the line

Separate successive runs of values of one sign by zeros of the original
function. A product of linear factors gives a guide to the desired signs,
with only finitely many simple zeros.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

/-- A continuous sign guide with simple zeros at actual zeros of the function. -/
structure Guide (f q : ℝ → ℝ) (K : Set ℝ) : Prop where
  /-- Continuous guide. -/
  cont : Continuous q
  /-- The guide has finitely many zeros. -/
  finite : {x | q x = 0}.Finite
  /-- Signs agree on the prescribed set. -/
  agree : ∀ x ∈ K, 0 < f x * q x
  /-- Every crossing is an actual zero of the function. -/
  root : ∀ x, q x = 0 → f x = 0
  /-- No crossing lies below the prescribed set. -/
  lower : ∀ x, q x = 0 → ∃ y ∈ K, y < x
  /-- Each zero has a continuous factor which is nonzero there. -/
  simple : ∀ x, q x = 0 → ∃ u : ℝ → ℝ, Continuous u ∧ u x ≠ 0 ∧
    ∀ t, q t = (t - x) * u t

variable {f q : ℝ → ℝ} {K : Set ℝ}

theorem sign_crossing (hf : Continuous f) {a b : ℝ} (hab : a ≤ b)
    (h : f a * f b < 0) : ∃ c ∈ Ioo a b, f c = 0 := by
  have he : 0 ∈ f '' Icc a b := by
    rcases mul_neg_iff.mp h with h | h
    · exact intermediate_value_Icc' hab hf.continuousOn ⟨h.2.le, h.1.le⟩
    exact intermediate_value_Icc hab hf.continuousOn ⟨h.1.le, h.2.le⟩
  obtain ⟨c, hc, h₀⟩ := he
  refine ⟨c, ⟨hc.1.lt_of_ne ?_, hc.2.lt_of_ne ?_⟩, h₀⟩
  · rintro rfl
    simp [h₀] at h
  rintro rfl
  simp [h₀] at h

private theorem sign_step {x y a b : ℝ} (h₁ : x * a < 0)
    (h₂ : 0 < a * b) (h₃ : 0 < y * b) : x * y < 0 := by
  rcases mul_neg_iff.mp h₁ with h₁ | h₁ <;>
    rcases mul_pos_iff.mp h₂ with h₂ | h₂ <;>
    rcases mul_pos_iff.mp h₃ with h₃ | h₃ <;>
    first | exact mul_neg_of_pos_of_neg h₁.1 h₃.1 | exact mul_neg_of_neg_of_pos h₁.1 h₃.1 |
      linarith

/-- Insert a new crossing before the first point of the current set. -/
theorem Guide.extend {a b r : ℝ} (hg : Guide f q (K ∩ Ici b))
    (ha : a ∈ K) (hb : b ∈ K) (har : a < r) (hrb : r < b)
    (hr : f r = 0) (h : ∀ x ∈ K, x < b → x < r ∧ f x * f b < 0) :
    Guide f (fun x ↦ (x - r) * q x) K := by
  have hn (x) (hx : x ≤ b) : q x ≠ 0 := by
    intro he
    obtain ⟨y, hy, hl⟩ := hg.lower x he
    exact (not_lt_of_ge (hx.trans hy.2)) hl
  refine ⟨(continuous_id.sub continuous_const).mul hg.cont, ?_, ?_, ?_, ?_, ?_⟩
  · refine ((finite_singleton r).union hg.finite).subset fun x hx ↦ ?_
    exact (mul_eq_zero.mp hx).imp (fun h ↦ sub_eq_zero.mp h) id
  · intro x hx
    rw [mul_left_comm]
    rcases lt_or_ge x b with hx' | hx'
    · obtain ⟨hxr, hsign⟩ := h x hx hx'
      have hq : 0 < q x * q b := by
        rcases lt_or_ge (q x * q b) 0 with hn' | hge
        · obtain ⟨c, hc, he⟩ := sign_crossing hg.cont hx'.le hn'
          exact (hn c hc.2.le he).elim
        exact hge.lt_of_ne (Ne.symm (mul_ne_zero (hn x hx'.le) (hn b le_rfl)))
      exact mul_pos_of_neg_of_neg (sub_neg.mpr hxr)
        (sign_step hsign (hg.agree b ⟨hb, le_rfl⟩) hq)
    exact mul_pos (sub_pos.mpr (hrb.trans_le hx')) (hg.agree x ⟨hx, hx'⟩)
  · intro x hx
    exact (mul_eq_zero.mp hx).elim (fun he ↦ (sub_eq_zero.mp he).symm ▸ hr) (hg.root x)
  · intro x hx
    rcases mul_eq_zero.mp hx with he | he
    · exact ⟨a, ha, (sub_eq_zero.mp he).symm ▸ har⟩
    obtain ⟨y, hy, hxy⟩ := hg.lower x he
    exact ⟨y, hy.1, hxy⟩
  intro x hx
  rcases mul_eq_zero.mp hx with he | he
  · rw [sub_eq_zero.mp he]
    exact ⟨q, hg.cont, hn r hrb.le, fun _ ↦ rfl⟩
  obtain ⟨u, hu, hne, heq⟩ := hg.simple x he
  have hxr : r < x := lt_of_not_ge fun h ↦ hn _ (h.trans hrb.le) he
  exact ⟨fun t ↦ (t-r)*u t, (continuous_id.sub continuous_const).mul hu,
    mul_ne_zero (sub_ne_zero.mpr hxr.ne') hne, fun t ↦ by rw [heq t, mul_left_comm]⟩

end TopologyByExample.FixedPointIndex.Cancellation
